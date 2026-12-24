// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'compute_instance_properties_response.dart';
import 'error_response_response.dart';

/// An Azure Machine Learning compute instance.
class const ComputeInstanceResponse({
  /// Location for the underlying compute
  final pulumi.Input<String?>? computeLocation,

  /// The type of compute
  /// Expected value is 'ComputeInstance'.
  required final pulumi.Input<String> computeType,

  /// The time at which the compute was created.
  required final pulumi.Input<String> createdOn,

  /// The description of the Machine Learning compute.
  final pulumi.Input<String?>? description,

  /// Opt-out of local authentication and ensure customers can use only MSI and AAD exclusively for authentication.
  final pulumi.Input<bool?>? disableLocalAuth,

  /// Indicating whether the compute was provisioned by user and brought from outside if true, or machine learning service provisioned it if false.
  required final pulumi.Input<bool> isAttachedCompute,

  /// The time at which the compute was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// Properties of ComputeInstance
  final pulumi.Input<ComputeInstancePropertiesResponse?>? properties,

  /// Errors during provisioning
  required final pulumi.Input<List<ErrorResponseResponse>> provisioningErrors,

  /// The provision state of the cluster. Valid values are Unknown, Updating, Provisioning, Succeeded, and Failed.
  required final pulumi.Input<String> provisioningState,

  /// ARM resource id of the underlying compute
  final pulumi.Input<String?>? resourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'computeLocation': ?computeLocation,
      'computeType': computeType,
      'createdOn': createdOn,
      'description': ?description,
      'disableLocalAuth': ?disableLocalAuth,
      'isAttachedCompute': isAttachedCompute,
      'modifiedOn': modifiedOn,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ComputeInstancePropertiesResponse,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'provisioningErrors':
          pulumi.Input.mapInputValue<
            List<ErrorResponseResponse>,
            List<Map<String, dynamic>>
          >(
            provisioningErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ErrorResponseResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
      'resourceId': ?resourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      computeLocation: pulumi.decodeOptionalInput(
        map['computeLocation'],
        pulumi.decodeString,
      ),
      computeType: pulumi.decodeInput(map['computeType'], pulumi.decodeString),
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disableLocalAuth: pulumi.decodeOptionalInput(
        map['disableLocalAuth'],
        pulumi.decodeBool,
      ),
      isAttachedCompute: pulumi.decodeInput(
        map['isAttachedCompute'],
        pulumi.decodeBool,
      ),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ComputeInstancePropertiesResponse.fromMap,
      ),
      provisioningErrors: pulumi.decodeInput(
        map['provisioningErrors'],
        (value) =>
            pulumi.decodeObjectList(value, ErrorResponseResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceId: pulumi.decodeOptionalInput(
        map['resourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
