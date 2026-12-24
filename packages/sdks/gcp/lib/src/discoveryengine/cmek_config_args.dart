// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cmek_config_single_region_key.dart';

/// {@template pulumi_discoveryengine_cmek_config_cmek_config_args_doc}
/// The set of arguments for CmekConfig.
/// {@endtemplate}
/// {@macro pulumi_discoveryengine_cmek_config_cmek_config_args_doc}
class const CmekConfigArgs({
  /// The unique id of the cmek config.
  required final pulumi.Input<String> cmekConfigId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// KMS key resource name which will be used to encrypt resources
  /// `projects/{project}/locations/{location}/keyRings/{keyRing}/cryptoKeys/{keyId}`.
  required final pulumi.Input<String> kmsKey,

  /// The geographic location where the CMEK config should reside. The value can
  /// only be one of "us" and "eu".
  required final pulumi.Input<String> location,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// Set the following CmekConfig as the default to be used for child resources
  /// if one is not specified. The default value is true.
  final pulumi.Input<bool?>? setDefault,

  /// Single-regional CMEKs that are required for some VAIS features.
  /// Structure is documented below.
  final pulumi.Input<List<CmekConfigSingleRegionKey>?>? singleRegionKeys,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cmekConfigId': cmekConfigId,
      'deletionPolicy': ?deletionPolicy,
      'kmsKey': kmsKey,
      'location': location,
      'project': ?project,
      'setDefault': ?setDefault,
      'singleRegionKeys':
          ?pulumi.Input.mapOptionalInputValue<
            List<CmekConfigSingleRegionKey>,
            List<Map<String, dynamic>>
          >(
            singleRegionKeys,
            (value) =>
                pulumi.Input.encodeList<
                  CmekConfigSingleRegionKey,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cmekConfigId: pulumi.decodeInput(
        map['cmekConfigId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      kmsKey: pulumi.decodeInput(map['kmsKey'], pulumi.decodeString),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      setDefault: pulumi.decodeOptionalInput(
        map['setDefault'],
        pulumi.decodeBool,
      ),
      singleRegionKeys: pulumi.decodeOptionalInput(
        map['singleRegionKeys'],
        (value) =>
            pulumi.decodeObjectList(value, CmekConfigSingleRegionKey.fromMap),
      ),
    );
  }
}
