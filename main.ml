open Dream

let get_reviews request =
  let%lwt reviews = Database.get_all_reviews () in
  json reviews request

let create_review request =
  let%lwt review_data = body_json request in
  let%lwt review = Database.create_review review_data in
  json review request

let get_review request =
  let id = param request "id" |> int_of_string in
  match%lwt Database.get_review_by_id id with
  | Some review -> json review request
  | None -> not_found request

let create_comment request =
  let review_id = param request "review_id" |> int_of_string in
  let%lwt comment_data = body_json request in
  let%lwt comment = Database.create_comment review_id comment_data in
  json comment request

let () =
  run
  @@ logger
  @@ router [
    get "/" (fun _ -> html "Code Review Platform API");
    get "/api/reviews" get_reviews;
    post "/api/reviews" create_review;
    get "/api/reviews/:id" get_review;
    post "/api/reviews/:id/comments" create_comment;
  ]
