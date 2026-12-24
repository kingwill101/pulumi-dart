// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetGoldengateDeploymentTypesGoldengateDeploymentType({
  /// The category of the Goldengate Deployment Type resource.
  required final pulumi.Input<String> category,

  /// The connection types of the Goldengate Deployment Type resource.
  required final pulumi.Input<List<String>> connectionTypes,

  /// The default username of the Goldengate Deployment Type resource.
  required final pulumi.Input<String> defaultUsername,

  /// The deployment type of the Goldengate Deployment Type resource.
  required final pulumi.Input<String> deploymentType,

  /// The display name of the Goldengate Deployment Type resource.
  required final pulumi.Input<String> displayName,

  /// The name of the Goldengate Deployment Type resource.
  required final pulumi.Input<String> name,

  /// The OGG version of the Goldengate Deployment Type resource.
  required final pulumi.Input<String> oggVersion,

  /// The source technologies of the Goldengate Deployment Type resource.
  required final pulumi.Input<List<String>> sourceTechnologies,

  /// The supported capabilities of the Goldengate Deployment Type resource.
  required final pulumi.Input<List<String>> supportedCapabilities,

  /// The supported technologies URL of the Goldengate Deployment Type resource.
  required final pulumi.Input<String> supportedTechnologiesUrl,

  /// The target technologies of the Goldengate Deployment Type resource.
  required final pulumi.Input<List<String>> targetTechnologies,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'category': category,
      'connectionTypes': connectionTypes,
      'defaultUsername': defaultUsername,
      'deploymentType': deploymentType,
      'displayName': displayName,
      'name': name,
      'oggVersion': oggVersion,
      'sourceTechnologies': sourceTechnologies,
      'supportedCapabilities': supportedCapabilities,
      'supportedTechnologiesUrl': supportedTechnologiesUrl,
      'targetTechnologies': targetTechnologies,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      category: pulumi.decodeInput(map['category'], pulumi.decodeString),
      connectionTypes: pulumi.decodeInput(
        map['connectionTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      defaultUsername: pulumi.decodeInput(
        map['defaultUsername'],
        pulumi.decodeString,
      ),
      deploymentType: pulumi.decodeInput(
        map['deploymentType'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      oggVersion: pulumi.decodeInput(map['oggVersion'], pulumi.decodeString),
      sourceTechnologies: pulumi.decodeInput(
        map['sourceTechnologies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedCapabilities: pulumi.decodeInput(
        map['supportedCapabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportedTechnologiesUrl: pulumi.decodeInput(
        map['supportedTechnologiesUrl'],
        pulumi.decodeString,
      ),
      targetTechnologies: pulumi.decodeInput(
        map['targetTechnologies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
