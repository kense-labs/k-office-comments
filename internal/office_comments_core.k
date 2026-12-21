namespace office_comments_core;

inline fn valid_anchor(start: i64, end: i64, doc_len: i64) -> bool {
    return start >= 0 && end >= start && end <= doc_len;
}
