// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_psc_config_service_attachment.dart';

class const InstancePscConfig({
  /// List of VPCs that are allowed ingress into the Looker instance.
  final pulumi.Input<List<String>?>? allowedVpcs,

  /// (Output)
  /// URI of the Looker service attachment.
  final pulumi.Input<String?>? lookerServiceAttachmentUri,

  /// List of egress service attachment configurations.
  /// Structure is documented below.
  final pulumi.Input<List<InstancePscConfigServiceAttachment>?>?
  serviceAttachments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedVpcs': ?allowedVpcs,
      'lookerServiceAttachmentUri': ?lookerServiceAttachmentUri,
      'serviceAttachments':
          ?pulumi.Input.mapOptionalInputValue<
            List<InstancePscConfigServiceAttachment>,
            List<Map<String, dynamic>>
          >(
            serviceAttachments,
            (value) =>
                pulumi.Input.encodeList<
                  InstancePscConfigServiceAttachment,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedVpcs: pulumi.decodeOptionalInput(
        map['allowedVpcs'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      lookerServiceAttachmentUri: pulumi.decodeOptionalInput(
        map['lookerServiceAttachmentUri'],
        pulumi.decodeString,
      ),
      serviceAttachments: pulumi.decodeOptionalInput(
        map['serviceAttachments'],
        (value) => pulumi.decodeObjectList(
          value,
          InstancePscConfigServiceAttachment.fromMap,
        ),
      ),
    );
  }
}
