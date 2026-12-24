import 'package:pulumi/pulumi.dart' as pulumi;

/// Immutable. The role this participant plays in the conversation. This field must be set during participant creation and is then immutable.
enum ParticipantRoleDialogflowV2beta1(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  roleUnspecified("ROLE_UNSPECIFIED"),
  humanAgent("HUMAN_AGENT"),
  automatedAgent("AUTOMATED_AGENT"),
  endUser("END_USER");

  static ParticipantRoleDialogflowV2beta1 fromValue(String value) =>
      switch (value) {
        "ROLE_UNSPECIFIED" => .roleUnspecified,
        "HUMAN_AGENT" => .humanAgent,
        "AUTOMATED_AGENT" => .automatedAgent,
        "END_USER" => .endUser,
        _ => throw ArgumentError(
          'Unknown ParticipantRoleDialogflowV2beta1 value: $value',
        ),
      };
}
