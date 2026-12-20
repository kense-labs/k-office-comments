import std;
import office_comments from "..";

fn main() {
    var th = office_comments::CommentThread { doc_len: 50, closed: false, count: 0, max_comments: 2 };
    let r = office_comments::add_comment(th, 5, 12, 18);
    assert(r.ok && r.comment_id == 1 && th.count == 1);

    th.closed = true;
    let cl = office_comments::add_comment(th, 5, 12, 10);
    assert(!cl.ok && cl.rc == 1 && th.count == 1);
    assert(office_comments::comments_diagnostic(cl.rc) == "comment_thread_closed");
    assert(office_comments::comments_diagnostic(0) == "ok");
    assert(office_comments::comments_diagnostic(1) == "comment_thread_closed");
    assert(office_comments::comments_diagnostic(2) == "invalid_comment_anchor_or_body");
    assert(office_comments::comments_diagnostic(3) == "comment_thread_full");
    assert(office_comments::comments_diagnostic(99) == "unknown_error");
    var cov_sp_1 = office_comments::CommentThread { doc_len: 50, closed: false, count: 0, max_comments: 2 };
    let cov_r_1 = office_comments::add_comment(cov_sp_1, 5, 12, 0);
    assert(!cov_r_1.ok && cov_r_1.rc == 2);
    var cov_tf = office_comments::CommentThread { doc_len: 50, closed: false, count: 2, max_comments: 2 };
    let cov_full = office_comments::add_comment(cov_tf, 1, 5, 10);
    assert(!cov_full.ok && cov_full.rc == 3);
    print("E2E OK");
}
