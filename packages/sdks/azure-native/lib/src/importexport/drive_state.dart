import 'package:pulumi/pulumi.dart' as pulumi;

/// The drive's current state.
enum DriveState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueSpecified("Specified"),
  valueReceived("Received"),
  valueNeverReceived("NeverReceived"),
  valueTransferring("Transferring"),
  valueCompleted("Completed"),
  valueCompletedMoreInfo("CompletedMoreInfo"),
  valueShippedBack("ShippedBack");

  static DriveState fromValue(String value) => switch (value) {
    "Specified" => .valueSpecified,
    "Received" => .valueReceived,
    "NeverReceived" => .valueNeverReceived,
    "Transferring" => .valueTransferring,
    "Completed" => .valueCompleted,
    "CompletedMoreInfo" => .valueCompletedMoreInfo,
    "ShippedBack" => .valueShippedBack,
    _ => throw ArgumentError('Unknown DriveState value: $value'),
  };
}
