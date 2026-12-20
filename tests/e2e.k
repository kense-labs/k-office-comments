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
    print("E2E OK");
}
