// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DestinationResponse({
  /// For publicly routable host.
  required final pulumi.Input<String> host,

  /// The port is the target port number that is accepted by the destination.
  required final pulumi.Input<int> port,

  /// PSC service attachments. Format: projects/*/regions/*/serviceAttachments/*
  required final pulumi.Input<String> serviceAttachment,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'port': port,
      'serviceAttachment': serviceAttachment,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      serviceAttachment: pulumi.decodeInput(
        map['serviceAttachment'],
        pulumi.decodeString,
      ),
    );
  }
}
