// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FlowTaskConnectorOperator({
  final pulumi.Input<String?>? amplitude,
  final pulumi.Input<String?>? customConnector,
  final pulumi.Input<String?>? datadog,
  final pulumi.Input<String?>? dynatrace,
  final pulumi.Input<String?>? googleAnalytics,
  final pulumi.Input<String?>? inforNexus,
  final pulumi.Input<String?>? marketo,
  final pulumi.Input<String?>? s3,
  final pulumi.Input<String?>? salesforce,
  final pulumi.Input<String?>? sapoData,
  final pulumi.Input<String?>? serviceNow,
  final pulumi.Input<String?>? singular,
  final pulumi.Input<String?>? slack,
  final pulumi.Input<String?>? trendmicro,
  final pulumi.Input<String?>? veeva,
  final pulumi.Input<String?>? zendesk,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'amplitude': ?amplitude,
      'customConnector': ?customConnector,
      'datadog': ?datadog,
      'dynatrace': ?dynatrace,
      'googleAnalytics': ?googleAnalytics,
      'inforNexus': ?inforNexus,
      'marketo': ?marketo,
      's3': ?s3,
      'salesforce': ?salesforce,
      'sapoData': ?sapoData,
      'serviceNow': ?serviceNow,
      'singular': ?singular,
      'slack': ?slack,
      'trendmicro': ?trendmicro,
      'veeva': ?veeva,
      'zendesk': ?zendesk,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      amplitude: pulumi.decodeOptionalInput(
        map['amplitude'],
        pulumi.decodeString,
      ),
      customConnector: pulumi.decodeOptionalInput(
        map['customConnector'],
        pulumi.decodeString,
      ),
      datadog: pulumi.decodeOptionalInput(map['datadog'], pulumi.decodeString),
      dynatrace: pulumi.decodeOptionalInput(
        map['dynatrace'],
        pulumi.decodeString,
      ),
      googleAnalytics: pulumi.decodeOptionalInput(
        map['googleAnalytics'],
        pulumi.decodeString,
      ),
      inforNexus: pulumi.decodeOptionalInput(
        map['inforNexus'],
        pulumi.decodeString,
      ),
      marketo: pulumi.decodeOptionalInput(map['marketo'], pulumi.decodeString),
      s3: pulumi.decodeOptionalInput(map['s3'], pulumi.decodeString),
      salesforce: pulumi.decodeOptionalInput(
        map['salesforce'],
        pulumi.decodeString,
      ),
      sapoData: pulumi.decodeOptionalInput(
        map['sapoData'],
        pulumi.decodeString,
      ),
      serviceNow: pulumi.decodeOptionalInput(
        map['serviceNow'],
        pulumi.decodeString,
      ),
      singular: pulumi.decodeOptionalInput(
        map['singular'],
        pulumi.decodeString,
      ),
      slack: pulumi.decodeOptionalInput(map['slack'], pulumi.decodeString),
      trendmicro: pulumi.decodeOptionalInput(
        map['trendmicro'],
        pulumi.decodeString,
      ),
      veeva: pulumi.decodeOptionalInput(map['veeva'], pulumi.decodeString),
      zendesk: pulumi.decodeOptionalInput(map['zendesk'], pulumi.decodeString),
    );
  }
}
