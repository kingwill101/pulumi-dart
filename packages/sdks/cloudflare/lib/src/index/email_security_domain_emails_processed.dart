// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EmailSecurityDomainEmailsProcessed({
  final pulumi.Input<String?>? timestamp,
  final pulumi.Input<int?>? totalEmailsProcessed,
  final pulumi.Input<int?>? totalEmailsProcessedPrevious,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timestamp': ?timestamp,
      'totalEmailsProcessed': ?totalEmailsProcessed,
      'totalEmailsProcessedPrevious': ?totalEmailsProcessedPrevious,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timestamp: pulumi.decodeOptionalInput(
        map['timestamp'],
        pulumi.decodeString,
      ),
      totalEmailsProcessed: pulumi.decodeOptionalInput(
        map['totalEmailsProcessed'],
        pulumi.decodeInt,
      ),
      totalEmailsProcessedPrevious: pulumi.decodeOptionalInput(
        map['totalEmailsProcessedPrevious'],
        pulumi.decodeInt,
      ),
    );
  }
}
