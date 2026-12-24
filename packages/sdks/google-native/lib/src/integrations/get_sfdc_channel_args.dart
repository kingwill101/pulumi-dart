// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_integrations_v1alpha_get_sfdc_channel_args_doc}
/// Arguments for getSfdcChannel.
/// {@endtemplate}
/// {@macro pulumi_integrations_v1alpha_get_sfdc_channel_args_doc}
class const GetSfdcChannelArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> productId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> sfdcChannelId,
  required final pulumi.Input<String> sfdcInstanceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'productId': productId,
      'project': ?project,
      'sfdcChannelId': sfdcChannelId,
      'sfdcInstanceId': sfdcInstanceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      productId: pulumi.decodeInput(map['productId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      sfdcChannelId: pulumi.decodeInput(
        map['sfdcChannelId'],
        pulumi.decodeString,
      ),
      sfdcInstanceId: pulumi.decodeInput(
        map['sfdcInstanceId'],
        pulumi.decodeString,
      ),
    );
  }
}
