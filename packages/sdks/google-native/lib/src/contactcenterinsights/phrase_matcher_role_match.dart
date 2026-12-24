import 'package:pulumi/pulumi.dart' as pulumi;

/// The role whose utterances the phrase matcher should be matched against. If the role is ROLE_UNSPECIFIED it will be matched against any utterances in the transcript.
enum PhraseMatcherRoleMatch(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  roleUnspecified("ROLE_UNSPECIFIED"),
  humanAgent("HUMAN_AGENT"),
  automatedAgent("AUTOMATED_AGENT"),
  endUser("END_USER"),
  anyAgent("ANY_AGENT");

  static PhraseMatcherRoleMatch fromValue(String value) => switch (value) {
    "ROLE_UNSPECIFIED" => .roleUnspecified,
    "HUMAN_AGENT" => .humanAgent,
    "AUTOMATED_AGENT" => .automatedAgent,
    "END_USER" => .endUser,
    "ANY_AGENT" => .anyAgent,
    _ => throw ArgumentError('Unknown PhraseMatcherRoleMatch value: $value'),
  };
}
