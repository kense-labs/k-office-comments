import std;
import office_comments from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cl in 0..2 {
        for cnt in 0..3 {
            for end_i in 0..2 {
                for bl in 0..2 {
                    let end = if end_i == 0 { 20 } else { 80 };
                    var th = office_comments::CommentThread { doc_len: 50, closed: cl == 1, count: cnt, max_comments: 2 };
                    let exp = cl == 0 && bl > 0 && end <= 50 && cnt < 2;
                    let r = office_comments::add_comment(th, 5, end, bl * 10);
                    let post = if exp {
                        r.rc == 0 && r.comment_id == cnt + 1 && th.count == cnt + 1
                    } else {
                        r.rc > 0 && r.comment_id == 0 && th.count == cnt
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
