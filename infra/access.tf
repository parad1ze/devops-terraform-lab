resource "github_branch_protection" "main" {
  repository_id  = github_repository.lab.node_id
  pattern        = "main"
  enforce_admins = true
  required_pull_request_reviews {
    required_approving_review_count = 1
    dismiss_stale_reviews = true
  }
}
resource "github_repository_collaborator" "reviewer" {
  repository = github_repository.lab.name
  username   = "leha3221"
  permission = "push"
}
