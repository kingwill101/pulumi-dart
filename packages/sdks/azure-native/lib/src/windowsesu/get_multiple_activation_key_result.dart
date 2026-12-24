// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getMultipleActivationKey.
class GetMultipleActivationKeyResult {
  /// Agreement number under which the key is requested.
  final String? agreementNumber;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// End of support of security updates activated by the MAK key.
  final String? expirationDate;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Number of activations/servers using the MAK key.
  final int? installedServerNumber;

  /// &lt;code&gt; true &lt;/code&gt; if user has eligible on-premises Windows physical or virtual machines, and that the requested key will only be used in their organization; &lt;code&gt; false &lt;/code&gt; otherwise.
  final bool? isEligible;

  /// The geo-location where the resource lives
  final String? location;

  /// MAK 5x5 key.
  final String? multipleActivationKey;

  /// The name of the resource
  final String? name;

  /// Type of OS for which the key is requested.
  final String? osType;
  final String? provisioningState;

  /// Type of support
  final String? supportType;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetMultipleActivationKeyResult].
  /// [agreementNumber] Agreement number under which the key is requested.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [expirationDate] End of support of security updates activated by the MAK key.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [installedServerNumber] Number of activations/servers using the MAK key.
  /// [isEligible] &lt;code&gt; true &lt;/code&gt; if user has eligible on-premises Windows physical or virtual machines, and that the requested key will only be used in their organization; &lt;code&gt; false &lt;/code&gt; otherwise.
  /// [location] The geo-location where the resource lives
  /// [multipleActivationKey] MAK 5x5 key.
  /// [name] The name of the resource
  /// [osType] Type of OS for which the key is requested.
  /// [provisioningState] Optional.
  /// [supportType] Type of support
  /// [tags] Resource tags.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.agreementNumber,
    this.azureApiVersion,
    this.expirationDate,
    this.id,
    this.installedServerNumber,
    this.isEligible,
    this.location,
    this.multipleActivationKey,
    this.name,
    this.osType,
    this.provisioningState,
    String? supportType,
    this.tags,
    this.type,
  }) : supportType = supportType ?? 'SupplementalServicing';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreementNumber': ?agreementNumber,
      'azureApiVersion': ?azureApiVersion,
      'expirationDate': ?expirationDate,
      'id': ?id,
      'installedServerNumber': ?installedServerNumber,
      'isEligible': ?isEligible,
      'location': ?location,
      'multipleActivationKey': ?multipleActivationKey,
      'name': ?name,
      'osType': ?osType,
      'provisioningState': ?provisioningState,
      'supportType': ?supportType,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementNumber: pulumi.decodeOptional(
        map['agreementNumber'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      expirationDate: pulumi.decodeOptional(
        map['expirationDate'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      installedServerNumber: pulumi.decodeOptional(
        map['installedServerNumber'],
        pulumi.decodeInt,
      ),
      isEligible: pulumi.decodeOptional(map['isEligible'], pulumi.decodeBool),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      multipleActivationKey: pulumi.decodeOptional(
        map['multipleActivationKey'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      osType: pulumi.decodeOptional(map['osType'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      supportType: pulumi.decodeOptional(
        map['supportType'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
