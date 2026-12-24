// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_windowsesu_multiple_activation_key_args_doc}
/// The set of arguments for MultipleActivationKey.
/// {@endtemplate}
/// {@macro pulumi_windowsesu_multiple_activation_key_args_doc}
class MultipleActivationKeyArgs {
  /// Agreement number under which the key is requested.
  final pulumi.Input<String?>? agreementNumber;

  /// Number of activations/servers using the MAK key.
  final pulumi.Input<int?>? installedServerNumber;

  /// &lt;code&gt; true &lt;/code&gt; if user has eligible on-premises Windows physical or virtual machines, and that the requested key will only be used in their organization; &lt;code&gt; false &lt;/code&gt; otherwise.
  final pulumi.Input<bool?>? isEligible;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The name of the MAK key.
  final pulumi.Input<String?>? multipleActivationKeyName;

  /// Type of OS for which the key is requested.
  final pulumi.Input<dynamic>? osType;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Type of support
  final pulumi.Input<dynamic>? supportType;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Creates a new [MultipleActivationKeyArgs].
  /// [agreementNumber] Agreement number under which the key is requested.
  /// [installedServerNumber] Number of activations/servers using the MAK key.
  /// [isEligible] &lt;code&gt; true &lt;/code&gt; if user has eligible on-premises Windows physical or virtual machines, and that the requested key will only be used in their organization; &lt;code&gt; false &lt;/code&gt; otherwise.
  /// [location] The geo-location where the resource lives
  /// [multipleActivationKeyName] The name of the MAK key.
  /// [osType] Type of OS for which the key is requested.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [supportType] Type of support
  /// [tags] Resource tags.
  new({
    this.agreementNumber,
    this.installedServerNumber,
    this.isEligible,
    this.location,
    this.multipleActivationKeyName,
    this.osType,
    required this.resourceGroupName,
    pulumi.Input<dynamic>? supportType,
    this.tags,
  }) : supportType =
           supportType ?? pulumi.Input.fromValue('SupplementalServicing');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agreementNumber': ?agreementNumber,
      'installedServerNumber': ?installedServerNumber,
      'isEligible': ?isEligible,
      'location': ?location,
      'multipleActivationKeyName': ?multipleActivationKeyName,
      'osType': ?osType,
      'resourceGroupName': resourceGroupName,
      'supportType': ?supportType,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agreementNumber: pulumi.decodeOptionalInput(
        map['agreementNumber'],
        pulumi.decodeString,
      ),
      installedServerNumber: pulumi.decodeOptionalInput(
        map['installedServerNumber'],
        pulumi.decodeInt,
      ),
      isEligible: pulumi.decodeOptionalInput(
        map['isEligible'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      multipleActivationKeyName: pulumi.decodeOptionalInput(
        map['multipleActivationKeyName'],
        pulumi.decodeString,
      ),
      osType: pulumi.decodeOptionalInput(map['osType'], (value) => value),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      supportType: pulumi.decodeOptionalInput(
        map['supportType'],
        (value) => value,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
