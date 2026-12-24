// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_rule_based_matching_exporting_config_s3_exporting.dart';

class const DomainRuleBasedMatchingExportingConfig({
  final pulumi.Input<DomainRuleBasedMatchingExportingConfigS3Exporting?>?
  s3Exporting,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Exporting':
          ?pulumi.Input.mapOptionalInputValue<
            DomainRuleBasedMatchingExportingConfigS3Exporting,
            Map<String, dynamic>
          >(s3Exporting, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Exporting: pulumi.decodeOptionalObjectInput(
        map['s3Exporting'],
        DomainRuleBasedMatchingExportingConfigS3Exporting.fromMap,
      ),
    );
  }
}
