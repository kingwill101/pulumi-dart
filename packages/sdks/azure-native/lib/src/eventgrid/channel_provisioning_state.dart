import 'package:pulumi/pulumi.dart' as pulumi;

/// Provisioning state of the channel.
enum ChannelProvisioningState(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueCreating("Creating"),
  valueUpdating("Updating"),
  valueDeleting("Deleting"),
  valueSucceeded("Succeeded"),
  valueCanceled("Canceled"),
  valueFailed("Failed"),
  valueIdleDueToMirroredPartnerTopicDeletion(
    "IdleDueToMirroredPartnerTopicDeletion",
  );

  static ChannelProvisioningState fromValue(String value) => switch (value) {
    "Creating" => .valueCreating,
    "Updating" => .valueUpdating,
    "Deleting" => .valueDeleting,
    "Succeeded" => .valueSucceeded,
    "Canceled" => .valueCanceled,
    "Failed" => .valueFailed,
    "IdleDueToMirroredPartnerTopicDeletion" =>
      .valueIdleDueToMirroredPartnerTopicDeletion,
    _ => throw ArgumentError('Unknown ChannelProvisioningState value: $value'),
  };
}
