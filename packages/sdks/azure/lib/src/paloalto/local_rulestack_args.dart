// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_paloalto_local_rulestack_local_rulestack_args_doc}
/// The set of arguments for LocalRulestack.
/// {@endtemplate}
/// {@macro pulumi_paloalto_local_rulestack_local_rulestack_args_doc}
class const LocalRulestackArgs({
  /// The setting to use for Anti-Spyware. Possible values include `BestPractice`, and `Custom`.
  final pulumi.Input<String?>? antiSpywareProfile,

  /// The setting to use for Anti-Virus. Possible values include `BestPractice`, and `Custom`.
  final pulumi.Input<String?>? antiVirusProfile,

  /// The description for this Local Rulestack.
  final pulumi.Input<String?>? description,

  /// TThe setting to use for DNS Subscription. Possible values include `BestPractice`, and `Custom`.
  final pulumi.Input<String?>? dnsSubscription,

  /// The setting to use for the File Blocking Profile. Possible values include `BestPractice`, and `Custom`.
  final pulumi.Input<String?>? fileBlockingProfile,

  /// The Azure Region where the Palo Alto Networks Rulestack should exist. Changing this forces a new Palo Alto Networks Rulestack to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Palo Alto Networks Rulestack. Changing this forces a new Palo Alto Networks Rulestack to be created.
  final pulumi.Input<String?>? name,

  /// The name of the Resource Group where the Palo Alto Networks Rulestack should exist. Changing this forces a new Palo Alto Networks Rulestack to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// The setting to use for the URL Filtering Profile. Possible values include `BestPractice`, and `Custom`.
  final pulumi.Input<String?>? urlFilteringProfile,

  /// The setting to use for the Vulnerability Profile. Possible values include `BestPractice`, and `Custom`.
  final pulumi.Input<String?>? vulnerabilityProfile,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'antiSpywareProfile': ?antiSpywareProfile,
      'antiVirusProfile': ?antiVirusProfile,
      'description': ?description,
      'dnsSubscription': ?dnsSubscription,
      'fileBlockingProfile': ?fileBlockingProfile,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'urlFilteringProfile': ?urlFilteringProfile,
      'vulnerabilityProfile': ?vulnerabilityProfile,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      antiSpywareProfile: pulumi.decodeOptionalInput(
        map['antiSpywareProfile'],
        pulumi.decodeString,
      ),
      antiVirusProfile: pulumi.decodeOptionalInput(
        map['antiVirusProfile'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dnsSubscription: pulumi.decodeOptionalInput(
        map['dnsSubscription'],
        pulumi.decodeString,
      ),
      fileBlockingProfile: pulumi.decodeOptionalInput(
        map['fileBlockingProfile'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      urlFilteringProfile: pulumi.decodeOptionalInput(
        map['urlFilteringProfile'],
        pulumi.decodeString,
      ),
      vulnerabilityProfile: pulumi.decodeOptionalInput(
        map['vulnerabilityProfile'],
        pulumi.decodeString,
      ),
    );
  }
}
