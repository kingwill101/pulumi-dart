// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Definition of awsRoute53DomainsDomainSummary
class const AwsRoute53DomainsDomainSummaryPropertiesResponse({
  /// &lt;p&gt;Indicates whether the domain is automatically renewed upon expiration.&lt;/p&gt;
  final pulumi.Input<bool?>? autoRenew,

  /// &lt;p&gt;The name of the domain that the summary information applies to.&lt;/p&gt;
  final pulumi.Input<String?>? domainName,

  /// &lt;p&gt;Expiration date of the domain in Unix time format and Coordinated Universal Time (UTC).&lt;/p&gt;
  final pulumi.Input<String?>? expiry,

  /// &lt;p&gt;Indicates whether a domain is locked from unauthorized transfer to another party.&lt;/p&gt;
  final pulumi.Input<bool?>? transferLock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoRenew': ?autoRenew,
      'domainName': ?domainName,
      'expiry': ?expiry,
      'transferLock': ?transferLock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoRenew: pulumi.decodeOptionalInput(
        map['autoRenew'],
        pulumi.decodeBool,
      ),
      domainName: pulumi.decodeOptionalInput(
        map['domainName'],
        pulumi.decodeString,
      ),
      expiry: pulumi.decodeOptionalInput(map['expiry'], pulumi.decodeString),
      transferLock: pulumi.decodeOptionalInput(
        map['transferLock'],
        pulumi.decodeBool,
      ),
    );
  }
}
