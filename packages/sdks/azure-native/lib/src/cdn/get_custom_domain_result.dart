import 'package:pulumi/pulumi.dart' as pulumi;

import 'cdn_managed_https_parameters_response.dart';
import 'system_data_response.dart';
import 'user_managed_https_parameters_response.dart';

/// Result data returned by getCustomDomain.
class const GetCustomDomainResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Certificate parameters for securing custom HTTPS
  final dynamic customHttpsParameters,

  /// Provisioning status of the custom domain.
  final String? customHttpsProvisioningState,

  /// Provisioning substate shows the progress of custom HTTPS enabling/disabling process step by step.
  final String? customHttpsProvisioningSubstate,

  /// The host name of the custom domain. Must be a domain name.
  final String? hostName,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// The name of the resource
  final String? name,

  /// Provisioning status of Custom Https of the custom domain.
  final String? provisioningState,

  /// Resource status of the custom domain.
  final String? resourceState,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Special validation or data may be required when delivering CDN to some regions due to local compliance reasons. E.g. ICP license number of a custom domain is required to deliver content in China.
  final String? validationData,
}) {
  /// Typed view of [customHttpsParameters].
  GetCustomDomainResultCustomHttpsParametersUnion?
  get customHttpsParametersValue => pulumi.decodeOptional(
    customHttpsParameters,
    GetCustomDomainResultCustomHttpsParametersUnion.fromValue,
  );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'customHttpsParameters': ?customHttpsParameters,
      'customHttpsProvisioningState': ?customHttpsProvisioningState,
      'customHttpsProvisioningSubstate': ?customHttpsProvisioningSubstate,
      'hostName': ?hostName,
      'id': ?id,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceState': ?resourceState,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
      'validationData': ?validationData,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      customHttpsParameters: pulumi.decodeOptional(
        map['customHttpsParameters'],
        (value) => value,
      ),
      customHttpsProvisioningState: pulumi.decodeOptional(
        map['customHttpsProvisioningState'],
        pulumi.decodeString,
      ),
      customHttpsProvisioningSubstate: pulumi.decodeOptional(
        map['customHttpsProvisioningSubstate'],
        pulumi.decodeString,
      ),
      hostName: pulumi.decodeOptional(map['hostName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceState: pulumi.decodeOptional(
        map['resourceState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      validationData: pulumi.decodeOptional(
        map['validationData'],
        pulumi.decodeString,
      ),
    );
  }
}

/// Typed variants selected by the 'certificateSource' wire property.
sealed class GetCustomDomainResultCustomHttpsParametersUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetCustomDomainResultCustomHttpsParametersUnion item => item,
    UserManagedHttpsParametersResponse item =>
      GetCustomDomainResultCustomHttpsParametersUnionAsUserManagedHttpsParametersResponse(
        item,
      ),
    CdnManagedHttpsParametersResponse item =>
      GetCustomDomainResultCustomHttpsParametersUnionAsCdnManagedHttpsParametersResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetCustomDomainResultCustomHttpsParametersUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetCustomDomainResultCustomHttpsParametersUnion value',
    ),
  };

  factory fromMap(
    Map<String, dynamic> map,
  ) => switch (map['certificateSource']) {
    'AzureKeyVault' =>
      GetCustomDomainResultCustomHttpsParametersUnionAsUserManagedHttpsParametersResponse(
        UserManagedHttpsParametersResponse.fromMap(map),
      ),
    'Cdn' =>
      GetCustomDomainResultCustomHttpsParametersUnionAsCdnManagedHttpsParametersResponse(
        CdnManagedHttpsParametersResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetCustomDomainResultCustomHttpsParametersUnion discriminator',
    ),
  };
}

final class const GetCustomDomainResultCustomHttpsParametersUnionAsUserManagedHttpsParametersResponse(
  final UserManagedHttpsParametersResponse value,
) extends GetCustomDomainResultCustomHttpsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'certificateSource': 'AzureKeyVault',
    ...value.toMap(),
  };
}

final class const GetCustomDomainResultCustomHttpsParametersUnionAsCdnManagedHttpsParametersResponse(
  final CdnManagedHttpsParametersResponse value,
) extends GetCustomDomainResultCustomHttpsParametersUnion {
  @override
  Map<String, dynamic> toMap() => {
    'certificateSource': 'Cdn',
    ...value.toMap(),
  };
}
