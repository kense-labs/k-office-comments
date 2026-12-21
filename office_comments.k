namespace office_comments;

import std;
import .internal.office_comments_core;

struct CommentThread {
    doc_len:      i64  = 100,
    closed:       bool = false,
    count:        i64  = 0,
    max_comments: i64  = 4,
}

struct CommentResult {
    ok:         bool = false,
    rc:         i64  = 0,
    comment_id: i64  = 0,
}

inline fn comments_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "comment_thread_closed"; }
    if rc == 2 { return "invalid_comment_anchor_or_body"; }
    if rc == 3 { return "comment_thread_full"; }
    return "unknown_error";
}

inline fn add_comment(th: CommentThread&, start: i64, end: i64, body_len: i64) -> CommentResult {
    if th.closed {
        return CommentResult { ok: false, rc: 1, .. };
    }
    if body_len <= 0 || !office_comments_core::valid_anchor(start, end, th.doc_len) {
        return CommentResult { ok: false, rc: 2, .. };
    }
    if th.count >= th.max_comments {
        return CommentResult { ok: false, rc: 3, .. };
    }
    th.count += 1;
    return CommentResult { ok: true, rc: 0, comment_id: th.count };
}
