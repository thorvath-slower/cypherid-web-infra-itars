# Restored "global" remote-state (CZID-276).
#
# prod/ecs/main.tf consumes data.terraform_remote_state.global.outputs.ssh_users,
# but the "global" remote-state data block was dropped from this stack's generated
# fogg.tf during the UCSF migration (only "cloud-env" was kept). Repointing the
# ecs-cluster module to a local copy makes the stack resolvable, which unmasks the
# undeclared reference. This block restores it, mirroring the same repo's
# prod/acm-validation/fogg.tf global block (the in-repo post-migration precedent).
#
# fogg note: this dependency belongs in the ecs component's fogg.yml inputs so a
# future `fogg apply` regenerates it into fogg.tf; until fogg is run in this line,
# it lives here (hand-maintained). Static-only per D3 — no plan/apply.
data "terraform_remote_state" "global" {
  backend = "s3"
  config = {
    bucket  = "idseq-terraform-infra"
    key     = "terraform/idseq/global.tfstate"
    region  = "us-west-2"
    profile = "idseq-dev"
  }
}
