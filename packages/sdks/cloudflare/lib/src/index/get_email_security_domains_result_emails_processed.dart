// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityDomainsResultEmailsProcessed({
  required final pulumi.Input<String> timestamp,
  required final pulumi.Input<int> totalEmailsProcessed,
  required final pulumi.Input<int> totalEmailsProcessedPrevious,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'timestamp': timestamp,
      'totalEmailsProcessed': totalEmailsProcessed,
      'totalEmailsProcessedPrevious': totalEmailsProcessedPrevious,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      timestamp: pulumi.decodeInput(map['timestamp'], pulumi.decodeString),
      totalEmailsProcessed: pulumi.decodeInput(
        map['totalEmailsProcessed'],
        pulumi.decodeInt,
      ),
      totalEmailsProcessedPrevious: pulumi.decodeInput(
        map['totalEmailsProcessedPrevious'],
        pulumi.decodeInt,
      ),
    );
  }
}
