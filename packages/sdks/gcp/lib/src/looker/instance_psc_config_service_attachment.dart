// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstancePscConfigServiceAttachment({
  /// (Output)
  /// Status of the service attachment connection.
  final pulumi.Input<String?>? connectionStatus,

  /// Fully qualified domain name that will be used in the private DNS record created for the service attachment.
  final pulumi.Input<String?>? localFqdn,

  /// URI of the service attachment to connect to.
  final pulumi.Input<String?>? targetServiceAttachmentUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionStatus': ?connectionStatus,
      'localFqdn': ?localFqdn,
      'targetServiceAttachmentUri': ?targetServiceAttachmentUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionStatus: pulumi.decodeOptionalInput(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      localFqdn: pulumi.decodeOptionalInput(
        map['localFqdn'],
        pulumi.decodeString,
      ),
      targetServiceAttachmentUri: pulumi.decodeOptionalInput(
        map['targetServiceAttachmentUri'],
        pulumi.decodeString,
      ),
    );
  }
}
