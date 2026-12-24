import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_configuration_response.dart';
import 'factory_git_hub_configuration_response.dart';
import 'factory_identity_response.dart';
import 'factory_vstsconfiguration_response.dart';
import 'global_parameter_specification_response.dart';
import 'purview_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getFactory.
class const GetFactoryResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Time the factory was created in ISO8601 format.
  final String? createTime,

  /// If eTag is provided in the response body, it may also be provided as a header per the normal etag convention.  Entity tags are used for comparing two or more entities from the same requested resource. HTTP/1.1 uses entity tags in the etag (section 14.19), If-Match (section 14.24), If-None-Match (section 14.26), and If-Range (section 14.27) header fields.
  final String? eTag,

  /// Properties to enable Customer Managed Key for the factory.
  final EncryptionConfigurationResponse? encryption,

  /// List of parameters for factory.
  final Map<String, GlobalParameterSpecificationResponse>? globalParameters,

  /// Fully qualified resource ID for the resource. E.g. "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}"
  final String? id,

  /// Managed service identity of the factory.
  final FactoryIdentityResponse? identity,

  /// The resource location.
  final String? location,

  /// The name of the resource
  final String? name,

  /// Factory provisioning state, example Succeeded.
  final String? provisioningState,

  /// Whether or not public network access is allowed for the data factory.
  final String? publicNetworkAccess,

  /// Purview information of the factory.
  final PurviewConfigurationResponse? purviewConfiguration,

  /// Git repo information of the factory.
  final dynamic repoConfiguration,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// The resource tags.
  final Map<String, String>? tags,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,

  /// Version of the factory.
  final String? version,
}) {
  /// Typed view of [repoConfiguration].
  GetFactoryResultRepoConfigurationUnion? get repoConfigurationValue =>
      pulumi.decodeOptional(
        repoConfiguration,
        GetFactoryResultRepoConfigurationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'createTime': ?createTime,
      'eTag': ?eTag,
      'encryption': ?encryption?.toMap(),
      'globalParameters': ?switch (globalParameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            GlobalParameterSpecificationResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'purviewConfiguration': ?purviewConfiguration?.toMap(),
      'repoConfiguration': ?repoConfiguration,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      eTag: pulumi.decodeOptional(map['eTag'], pulumi.decodeString),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionConfigurationResponse.fromMap,
      ),
      globalParameters: pulumi.decodeOptional(
        map['globalParameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          GlobalParameterSpecificationResponse.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        FactoryIdentityResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      purviewConfiguration: pulumi.decodeNullableObject(
        map['purviewConfiguration'],
        PurviewConfigurationResponse.fromMap,
      ),
      repoConfiguration: pulumi.decodeOptional(
        map['repoConfiguration'],
        (value) => value,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetFactoryResultRepoConfigurationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetFactoryResultRepoConfigurationUnion item => item,
    FactoryGitHubConfigurationResponse item =>
      GetFactoryResultRepoConfigurationUnionAsFactoryGitHubConfigurationResponse(
        item,
      ),
    FactoryVSTSConfigurationResponse item =>
      GetFactoryResultRepoConfigurationUnionAsFactoryVSTSConfigurationResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      GetFactoryResultRepoConfigurationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetFactoryResultRepoConfigurationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'FactoryGitHubConfiguration' =>
      GetFactoryResultRepoConfigurationUnionAsFactoryGitHubConfigurationResponse(
        FactoryGitHubConfigurationResponse.fromMap(map),
      ),
    'FactoryVSTSConfiguration' =>
      GetFactoryResultRepoConfigurationUnionAsFactoryVSTSConfigurationResponse(
        FactoryVSTSConfigurationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetFactoryResultRepoConfigurationUnion discriminator',
    ),
  };
}

final class const GetFactoryResultRepoConfigurationUnionAsFactoryGitHubConfigurationResponse(
  final FactoryGitHubConfigurationResponse value,
) extends GetFactoryResultRepoConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FactoryGitHubConfiguration',
    ...value.toMap(),
  };
}

final class const GetFactoryResultRepoConfigurationUnionAsFactoryVSTSConfigurationResponse(
  final FactoryVSTSConfigurationResponse value,
) extends GetFactoryResultRepoConfigurationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FactoryVSTSConfiguration',
    ...value.toMap(),
  };
}
