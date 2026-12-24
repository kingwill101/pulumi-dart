// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Ticket Info of the role eligibility
class const RoleEligibilityScheduleRequestPropertiesResponseTicketInfo({
  /// Ticket number for the role eligibility
  final pulumi.Input<String?>? ticketNumber,

  /// Ticket system name for the role eligibility
  final pulumi.Input<String?>? ticketSystem,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ticketNumber': ?ticketNumber,
      'ticketSystem': ?ticketSystem,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ticketNumber: pulumi.decodeOptionalInput(
        map['ticketNumber'],
        pulumi.decodeString,
      ),
      ticketSystem: pulumi.decodeOptionalInput(
        map['ticketSystem'],
        pulumi.decodeString,
      ),
    );
  }
}
