// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Mcc cache node resource auto update properties.
class const MccCacheNodeAutoUpdateInfoResponse({
  /// Auto update last applied status.
  required final pulumi.Input<int> autoUpdateLastAppliedStatus,

  /// Auto update last applied detailed status text.
  required final pulumi.Input<String> autoUpdateLastAppliedStatusDetailedText,

  /// Auto update last applied status text.
  required final pulumi.Input<String> autoUpdateLastAppliedStatusText,

  /// Auto update Ring Type.
  required final pulumi.Input<int> autoUpdateRingType,

  /// Auto update entity created datetime.
  required final pulumi.Input<String> createdDateTimeUtc,

  /// Auto update image uri before update.
  required final pulumi.Input<String> imageUriBeforeUpdate,

  /// Auto update image uri targetted to update.
  required final pulumi.Input<String> imageUriTargeted,

  /// Auto update image uri at Terminal.
  required final pulumi.Input<String> imageUriTerminal,

  /// Auto update image uri after update.
  required final pulumi.Input<String> movedToTerminalStateDateTime,

  /// This text describing the purpose of the plan of auto update.
  required final pulumi.Input<String> planChangeLogText,

  /// Auto update planId.
  required final pulumi.Input<double> planId,

  /// Auto update image uri after update.
  required final pulumi.Input<int> ruleRequestedDay,

  /// Auto update rule requested hour.
  required final pulumi.Input<String> ruleRequestedHour,

  /// Auto update rule requested minute.
  required final pulumi.Input<String> ruleRequestedMinute,

  /// Auto update image uri before update.
  required final pulumi.Input<int> ruleRequestedWeek,

  /// Auto update time to go live date time.
  required final pulumi.Input<String> timeToGoLiveDateTime,

  /// Auto update entity last updated datetime.
  required final pulumi.Input<String> updatedRegistryDateTimeUtc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoUpdateLastAppliedStatus': autoUpdateLastAppliedStatus,
      'autoUpdateLastAppliedStatusDetailedText':
          autoUpdateLastAppliedStatusDetailedText,
      'autoUpdateLastAppliedStatusText': autoUpdateLastAppliedStatusText,
      'autoUpdateRingType': autoUpdateRingType,
      'createdDateTimeUtc': createdDateTimeUtc,
      'imageUriBeforeUpdate': imageUriBeforeUpdate,
      'imageUriTargeted': imageUriTargeted,
      'imageUriTerminal': imageUriTerminal,
      'movedToTerminalStateDateTime': movedToTerminalStateDateTime,
      'planChangeLogText': planChangeLogText,
      'planId': planId,
      'ruleRequestedDay': ruleRequestedDay,
      'ruleRequestedHour': ruleRequestedHour,
      'ruleRequestedMinute': ruleRequestedMinute,
      'ruleRequestedWeek': ruleRequestedWeek,
      'timeToGoLiveDateTime': timeToGoLiveDateTime,
      'updatedRegistryDateTimeUtc': updatedRegistryDateTimeUtc,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoUpdateLastAppliedStatus: pulumi.decodeInput(
        map['autoUpdateLastAppliedStatus'],
        pulumi.decodeInt,
      ),
      autoUpdateLastAppliedStatusDetailedText: pulumi.decodeInput(
        map['autoUpdateLastAppliedStatusDetailedText'],
        pulumi.decodeString,
      ),
      autoUpdateLastAppliedStatusText: pulumi.decodeInput(
        map['autoUpdateLastAppliedStatusText'],
        pulumi.decodeString,
      ),
      autoUpdateRingType: pulumi.decodeInput(
        map['autoUpdateRingType'],
        pulumi.decodeInt,
      ),
      createdDateTimeUtc: pulumi.decodeInput(
        map['createdDateTimeUtc'],
        pulumi.decodeString,
      ),
      imageUriBeforeUpdate: pulumi.decodeInput(
        map['imageUriBeforeUpdate'],
        pulumi.decodeString,
      ),
      imageUriTargeted: pulumi.decodeInput(
        map['imageUriTargeted'],
        pulumi.decodeString,
      ),
      imageUriTerminal: pulumi.decodeInput(
        map['imageUriTerminal'],
        pulumi.decodeString,
      ),
      movedToTerminalStateDateTime: pulumi.decodeInput(
        map['movedToTerminalStateDateTime'],
        pulumi.decodeString,
      ),
      planChangeLogText: pulumi.decodeInput(
        map['planChangeLogText'],
        pulumi.decodeString,
      ),
      planId: pulumi.decodeInput(map['planId'], pulumi.decodeNumber),
      ruleRequestedDay: pulumi.decodeInput(
        map['ruleRequestedDay'],
        pulumi.decodeInt,
      ),
      ruleRequestedHour: pulumi.decodeInput(
        map['ruleRequestedHour'],
        pulumi.decodeString,
      ),
      ruleRequestedMinute: pulumi.decodeInput(
        map['ruleRequestedMinute'],
        pulumi.decodeString,
      ),
      ruleRequestedWeek: pulumi.decodeInput(
        map['ruleRequestedWeek'],
        pulumi.decodeInt,
      ),
      timeToGoLiveDateTime: pulumi.decodeInput(
        map['timeToGoLiveDateTime'],
        pulumi.decodeString,
      ),
      updatedRegistryDateTimeUtc: pulumi.decodeInput(
        map['updatedRegistryDateTimeUtc'],
        pulumi.decodeString,
      ),
    );
  }
}
