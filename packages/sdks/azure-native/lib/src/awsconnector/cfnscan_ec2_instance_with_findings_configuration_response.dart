import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of CFNScanEc2InstanceWithFindingsConfiguration
class const CFNScanEc2InstanceWithFindingsConfigurationResponse({
  /// Property ebsVolumes
  final pulumi.Input<bool?>? ebsVolumes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ebsVolumes': ?ebsVolumes};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ebsVolumes: pulumi.decodeOptionalInput(
        map['ebsVolumes'],
        pulumi.decodeBool,
      ),
    );
  }
}
