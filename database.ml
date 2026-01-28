open Lwt

type review = {
  id: int;
  title: string;
  description: string;
  author: string;
  status: string;
  created_at: string;
}

type comment = {
  id: int;
  review_id: int;
  content: string;
  author: string;
  created_at: string;
}

let reviews = ref []
let comments = ref []
let next_review_id = ref 1
let next_comment_id = ref 1

let get_all_reviews () =
  Lwt.return !reviews

let get_review_by_id id =
  Lwt.return (List.find_opt (fun r -> r.id = id) !reviews)

let create_review data =
  let review = {
    id = !next_review_id;
    title = Yojson.Safe.Util.member "title" data |> Yojson.Safe.Util.to_string;
    description = Yojson.Safe.Util.member "description" data |> Yojson.Safe.Util.to_string;
    author = Yojson.Safe.Util.member "author" data |> Yojson.Safe.Util.to_string;
    status = "open";
    created_at = string_of_float (Unix.time ());
  } in
  reviews := review :: !reviews;
  next_review_id := !next_review_id + 1;
  Lwt.return review

let create_comment review_id data =
  let comment = {
    id = !next_comment_id;
    review_id;
    content = Yojson.Safe.Util.member "content" data |> Yojson.Safe.Util.to_string;
    author = Yojson.Safe.Util.member "author" data |> Yojson.Safe.Util.to_string;
    created_at = string_of_float (Unix.time ());
  } in
  comments := comment :: !comments;
  next_comment_id := !next_comment_id + 1;
  Lwt.return comment
