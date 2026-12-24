// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'file_share_provisioning_recommendation_input.dart';

/// {@template pulumi_fileshares_get_file_share_provisioning_recommendation_args_doc}
/// Arguments for getFileShareProvisioningRecommendation.
/// {@endtemplate}
/// {@macro pulumi_fileshares_get_file_share_provisioning_recommendation_args_doc}
class const GetFileShareProvisioningRecommendationArgs({
  /// The name of the Azure region.
  required final pulumi.Input<String> location,

  /// The properties of the file share provisioning recommendation input.
  required final pulumi.Input<FileShareProvisioningRecommendationInput>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'properties':
          pulumi.Input.mapInputValue<
            FileShareProvisioningRecommendationInput,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        FileShareProvisioningRecommendationInput.fromMap,
      ),
    );
  }
}
