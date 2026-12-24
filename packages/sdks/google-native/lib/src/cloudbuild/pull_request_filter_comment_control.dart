import 'package:pulumi/pulumi.dart' as pulumi;

/// Configure builds to run whether a repository owner or collaborator need to comment `/gcbrun`.
enum PullRequestFilterCommentControl(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  commentsDisabled("COMMENTS_DISABLED"),
  commentsEnabled("COMMENTS_ENABLED"),
  commentsEnabledForExternalContributorsOnly(
    "COMMENTS_ENABLED_FOR_EXTERNAL_CONTRIBUTORS_ONLY",
  );

  static PullRequestFilterCommentControl fromValue(String value) =>
      switch (value) {
        "COMMENTS_DISABLED" => .commentsDisabled,
        "COMMENTS_ENABLED" => .commentsEnabled,
        "COMMENTS_ENABLED_FOR_EXTERNAL_CONTRIBUTORS_ONLY" =>
          .commentsEnabledForExternalContributorsOnly,
        _ => throw ArgumentError(
          'Unknown PullRequestFilterCommentControl value: $value',
        ),
      };
}
