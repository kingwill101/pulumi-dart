// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SecuritySolutionRecommendationsEnabled({
  /// Is Principal Authentication enabled for the ACR repository? Defaults to `true`.
  final pulumi.Input<bool?>? acrAuthentication,

  /// Is Agent send underutilized messages enabled? Defaults to `true`.
  final pulumi.Input<bool?>? agentSendUnutilizedMsg,

  /// Is Security related system configuration issues identified? Defaults to `true`.
  final pulumi.Input<bool?>? baseline,

  /// Is IoT Edge Hub memory optimized? Defaults to `true`.
  final pulumi.Input<bool?>? edgeHubMemOptimize,

  /// Is logging configured for IoT Edge module? Defaults to `true`.
  final pulumi.Input<bool?>? edgeLoggingOption,

  /// Is inconsistent module settings enabled for SecurityGroup? Defaults to `true`.
  final pulumi.Input<bool?>? inconsistentModuleSettings,

  /// is Azure IoT Security agent installed? Defaults to `true`.
  final pulumi.Input<bool?>? installAgent,

  /// Is Default IP filter policy denied? Defaults to `true`.
  final pulumi.Input<bool?>? ipFilterDenyAll,

  /// Is IP filter rule source allowable IP range too large? Defaults to `true`.
  final pulumi.Input<bool?>? ipFilterPermissiveRule,

  /// Is any ports open on the device? Defaults to `true`.
  final pulumi.Input<bool?>? openPorts,

  /// Does firewall policy exist which allow necessary communication to/from the device? Defaults to `true`.
  final pulumi.Input<bool?>? permissiveFirewallPolicy,

  /// Is only necessary addresses or ports are permitted in? Defaults to `true`.
  final pulumi.Input<bool?>? permissiveInputFirewallRules,

  /// Is only necessary addresses or ports are permitted out? Defaults to `true`.
  final pulumi.Input<bool?>? permissiveOutputFirewallRules,

  /// Is high level permissions are needed for the module? Defaults to `true`.
  final pulumi.Input<bool?>? privilegedDockerOptions,

  /// Is any credentials shared among devices? Defaults to `true`.
  final pulumi.Input<bool?>? sharedCredentials,

  /// Does TLS cipher suite need to be updated? Defaults to `true`.
  final pulumi.Input<bool?>? vulnerableTlsCipherSuite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrAuthentication': ?acrAuthentication,
      'agentSendUnutilizedMsg': ?agentSendUnutilizedMsg,
      'baseline': ?baseline,
      'edgeHubMemOptimize': ?edgeHubMemOptimize,
      'edgeLoggingOption': ?edgeLoggingOption,
      'inconsistentModuleSettings': ?inconsistentModuleSettings,
      'installAgent': ?installAgent,
      'ipFilterDenyAll': ?ipFilterDenyAll,
      'ipFilterPermissiveRule': ?ipFilterPermissiveRule,
      'openPorts': ?openPorts,
      'permissiveFirewallPolicy': ?permissiveFirewallPolicy,
      'permissiveInputFirewallRules': ?permissiveInputFirewallRules,
      'permissiveOutputFirewallRules': ?permissiveOutputFirewallRules,
      'privilegedDockerOptions': ?privilegedDockerOptions,
      'sharedCredentials': ?sharedCredentials,
      'vulnerableTlsCipherSuite': ?vulnerableTlsCipherSuite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrAuthentication: pulumi.decodeOptionalInput(
        map['acrAuthentication'],
        pulumi.decodeBool,
      ),
      agentSendUnutilizedMsg: pulumi.decodeOptionalInput(
        map['agentSendUnutilizedMsg'],
        pulumi.decodeBool,
      ),
      baseline: pulumi.decodeOptionalInput(map['baseline'], pulumi.decodeBool),
      edgeHubMemOptimize: pulumi.decodeOptionalInput(
        map['edgeHubMemOptimize'],
        pulumi.decodeBool,
      ),
      edgeLoggingOption: pulumi.decodeOptionalInput(
        map['edgeLoggingOption'],
        pulumi.decodeBool,
      ),
      inconsistentModuleSettings: pulumi.decodeOptionalInput(
        map['inconsistentModuleSettings'],
        pulumi.decodeBool,
      ),
      installAgent: pulumi.decodeOptionalInput(
        map['installAgent'],
        pulumi.decodeBool,
      ),
      ipFilterDenyAll: pulumi.decodeOptionalInput(
        map['ipFilterDenyAll'],
        pulumi.decodeBool,
      ),
      ipFilterPermissiveRule: pulumi.decodeOptionalInput(
        map['ipFilterPermissiveRule'],
        pulumi.decodeBool,
      ),
      openPorts: pulumi.decodeOptionalInput(
        map['openPorts'],
        pulumi.decodeBool,
      ),
      permissiveFirewallPolicy: pulumi.decodeOptionalInput(
        map['permissiveFirewallPolicy'],
        pulumi.decodeBool,
      ),
      permissiveInputFirewallRules: pulumi.decodeOptionalInput(
        map['permissiveInputFirewallRules'],
        pulumi.decodeBool,
      ),
      permissiveOutputFirewallRules: pulumi.decodeOptionalInput(
        map['permissiveOutputFirewallRules'],
        pulumi.decodeBool,
      ),
      privilegedDockerOptions: pulumi.decodeOptionalInput(
        map['privilegedDockerOptions'],
        pulumi.decodeBool,
      ),
      sharedCredentials: pulumi.decodeOptionalInput(
        map['sharedCredentials'],
        pulumi.decodeBool,
      ),
      vulnerableTlsCipherSuite: pulumi.decodeOptionalInput(
        map['vulnerableTlsCipherSuite'],
        pulumi.decodeBool,
      ),
    );
  }
}
