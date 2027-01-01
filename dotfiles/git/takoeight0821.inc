# mise-config — git include fragment for ~/ghq/github.com/takoeight0821/.
# Deployed to ~/.config/git/takoeight0821.inc with `mise dot apply` (copy).
#
# Adapted from nix-config dotfiles/git/takoeight0821.inc. In nix-config the
# includeIf is wired from modules/shell.nix; here it is declared under
# [bootstrap.settings.git] in mise.toml (enabled in P3 together with the
# ghtkn credential-helper switch).
#
# The empty `helper =` resets the inherited `gh auth git-credential` helper
# before adding the ghtkn one below -- without the reset, the inherited helper
# answers first and ghtkn never gets called.
[credential]
	helper =

[credential "https://github.com"]
	helper =
	helper = !ghtkn git-credential
	useHttpPath = true