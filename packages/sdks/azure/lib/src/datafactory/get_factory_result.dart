// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_factory_github_configuration.dart';
import 'get_factory_identity.dart';
import 'get_factory_vsts_configuration.dart';

/// Result data returned by getFactory.
class const GetFactoryResult({
  /// A `githubConfiguration` block as defined below.
  final List<GetFactoryGithubConfiguration>? githubConfigurations,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetFactoryIdentity>? identities,

  /// The Azure Region where the Azure Data Factory exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// A mapping of tags assigned to the Azure Data Factory.
  final Map<String, String>? tags,

  /// A `vstsConfiguration` block as defined below.
  final List<GetFactoryVstsConfiguration>? vstsConfigurations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'githubConfigurations': ?switch (githubConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFactoryGithubConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetFactoryIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
      'vstsConfigurations': ?switch (vstsConfigurations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetFactoryVstsConfiguration,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      githubConfigurations: pulumi.decodeOptional(
        map['githubConfigurations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetFactoryGithubConfiguration.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetFactoryIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vstsConfigurations: pulumi.decodeOptional(
        map['vstsConfigurations'],
        (value) =>
            pulumi.decodeObjectList(value, GetFactoryVstsConfiguration.fromMap),
      ),
    );
  }
}
