// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describe the additional data of governance assignment - optional
class const GovernanceAssignmentAdditionalDataResponse({
  /// Ticket link associated with this governance assignment - for example: https://snow.com
  final pulumi.Input<String?>? ticketLink,

  /// Ticket number associated with this governance assignment
  final pulumi.Input<int?>? ticketNumber,

  /// The ticket status associated with this governance assignment - for example: Active
  final pulumi.Input<String?>? ticketStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ticketLink': ?ticketLink,
      'ticketNumber': ?ticketNumber,
      'ticketStatus': ?ticketStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ticketLink: pulumi.decodeOptionalInput(
        map['ticketLink'],
        pulumi.decodeString,
      ),
      ticketNumber: pulumi.decodeOptionalInput(
        map['ticketNumber'],
        pulumi.decodeInt,
      ),
      ticketStatus: pulumi.decodeOptionalInput(
        map['ticketStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
