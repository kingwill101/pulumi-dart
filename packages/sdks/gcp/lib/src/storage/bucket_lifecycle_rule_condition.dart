// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BucketLifecycleRuleCondition({
  /// Minimum age of an object in days to satisfy this condition. **Note** To set `0` value of `age`, `sendAgeIfZero` should be set `true` otherwise `0` value of `age` field will be ignored.
  final pulumi.Input<int?>? age,

  /// A date in the RFC 3339 format YYYY-MM-DD. This condition is satisfied when an object is created before midnight of the specified date in UTC.
  final pulumi.Input<String?>? createdBefore,

  /// A date in the RFC 3339 format YYYY-MM-DD. This condition is satisfied when the customTime metadata for the object is set to an earlier date than the date used in this lifecycle condition.
  final pulumi.Input<String?>? customTimeBefore,

  /// Days since the date set in the `customTime` metadata for the object. This condition is satisfied when the current date and time is at least the specified number of days after the `customTime`. Due to a current bug you are unable to set this value to `0` within Terraform. When set to `0` it will be ignored, and your state will treat it as though you supplied no `daysSinceCustomTime` condition.
  final pulumi.Input<int?>? daysSinceCustomTime,

  /// Relevant only for versioned objects. Number of days elapsed since the noncurrent timestamp of an object. Due to a current bug you are unable to set this value to `0` within Terraform. When set to `0` it will be ignored, and your state will treat it as though you supplied no `daysSinceNoncurrentTime` condition.
  final pulumi.Input<int?>? daysSinceNoncurrentTime,

  /// One or more matching name prefixes to satisfy this condition.
  final pulumi.Input<List<String>?>? matchesPrefixes,

  /// [Storage Class](https://cloud.google.com/storage/docs/storage-classes) of objects to satisfy this condition. Supported values include: `STANDARD`, `MULTI_REGIONAL`, `REGIONAL`, `NEARLINE`, `COLDLINE`, `ARCHIVE`, `DURABLE_REDUCED_AVAILABILITY`.
  final pulumi.Input<List<String>?>? matchesStorageClasses,

  /// One or more matching name suffixes to satisfy this condition.
  final pulumi.Input<List<String>?>? matchesSuffixes,

  /// Relevant only for versioned objects. The date in RFC 3339 (e.g. `2017-06-13`) when the object became nonconcurrent. Due to a current bug you are unable to set this value to `0` within Terraform. When set to `0` it will be ignored, and your state will treat it as though you supplied no `noncurrentTimeBefore` condition.
  final pulumi.Input<String?>? noncurrentTimeBefore,

  /// Relevant only for versioned objects. The number of newer versions of an object to satisfy this condition. Due to a current bug you are unable to set this value to `0` within Terraform. When set to `0` it will be ignored and your state will treat it as though you supplied no `numNewerVersions` condition.
  final pulumi.Input<int?>? numNewerVersions,

  /// While set true, `age` value will be sent in the request even for zero value of the field. This field is only useful and required for setting 0 value to the `age` field. It can be used alone or together with `age` attribute. **NOTE** `age` attibute with `0` value will be ommitted from the API request if `sendAgeIfZero` field is having `false` value.
  final pulumi.Input<bool?>? sendAgeIfZero,

  /// While set true, `daysSinceCustomTime` value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the `daysSinceCustomTime` field. It can be used alone or together with `daysSinceCustomTime`.
  final pulumi.Input<bool?>? sendDaysSinceCustomTimeIfZero,

  /// While set true, `daysSinceNoncurrentTime` value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the `daysSinceNoncurrentTime` field. It can be used alone or together with `daysSinceNoncurrentTime`.
  final pulumi.Input<bool?>? sendDaysSinceNoncurrentTimeIfZero,

  /// While set true, `numNewerVersions` value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the `numNewerVersions` field. It can be used alone or together with `numNewerVersions`.
  final pulumi.Input<bool?>? sendNumNewerVersionsIfZero,

  /// Objects having a size greater than this value in bytes will be matched.
  final pulumi.Input<int?>? sizeAboveBytes,

  /// Objects having a size smaller than this value in bytes will be matched.
  final pulumi.Input<int?>? sizeBelowBytes,

  /// Match to live and/or archived objects. Unversioned buckets have only live objects. Supported values include: `"LIVE"`, `"ARCHIVED"`, `"ANY"`.
  final pulumi.Input<String?>? withState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'age': ?age,
      'createdBefore': ?createdBefore,
      'customTimeBefore': ?customTimeBefore,
      'daysSinceCustomTime': ?daysSinceCustomTime,
      'daysSinceNoncurrentTime': ?daysSinceNoncurrentTime,
      'matchesPrefixes': ?matchesPrefixes,
      'matchesStorageClasses': ?matchesStorageClasses,
      'matchesSuffixes': ?matchesSuffixes,
      'noncurrentTimeBefore': ?noncurrentTimeBefore,
      'numNewerVersions': ?numNewerVersions,
      'sendAgeIfZero': ?sendAgeIfZero,
      'sendDaysSinceCustomTimeIfZero': ?sendDaysSinceCustomTimeIfZero,
      'sendDaysSinceNoncurrentTimeIfZero': ?sendDaysSinceNoncurrentTimeIfZero,
      'sendNumNewerVersionsIfZero': ?sendNumNewerVersionsIfZero,
      'sizeAboveBytes': ?sizeAboveBytes,
      'sizeBelowBytes': ?sizeBelowBytes,
      'withState': ?withState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      age: pulumi.decodeOptionalInput(map['age'], pulumi.decodeInt),
      createdBefore: pulumi.decodeOptionalInput(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      customTimeBefore: pulumi.decodeOptionalInput(
        map['customTimeBefore'],
        pulumi.decodeString,
      ),
      daysSinceCustomTime: pulumi.decodeOptionalInput(
        map['daysSinceCustomTime'],
        pulumi.decodeInt,
      ),
      daysSinceNoncurrentTime: pulumi.decodeOptionalInput(
        map['daysSinceNoncurrentTime'],
        pulumi.decodeInt,
      ),
      matchesPrefixes: pulumi.decodeOptionalInput(
        map['matchesPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchesStorageClasses: pulumi.decodeOptionalInput(
        map['matchesStorageClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchesSuffixes: pulumi.decodeOptionalInput(
        map['matchesSuffixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      noncurrentTimeBefore: pulumi.decodeOptionalInput(
        map['noncurrentTimeBefore'],
        pulumi.decodeString,
      ),
      numNewerVersions: pulumi.decodeOptionalInput(
        map['numNewerVersions'],
        pulumi.decodeInt,
      ),
      sendAgeIfZero: pulumi.decodeOptionalInput(
        map['sendAgeIfZero'],
        pulumi.decodeBool,
      ),
      sendDaysSinceCustomTimeIfZero: pulumi.decodeOptionalInput(
        map['sendDaysSinceCustomTimeIfZero'],
        pulumi.decodeBool,
      ),
      sendDaysSinceNoncurrentTimeIfZero: pulumi.decodeOptionalInput(
        map['sendDaysSinceNoncurrentTimeIfZero'],
        pulumi.decodeBool,
      ),
      sendNumNewerVersionsIfZero: pulumi.decodeOptionalInput(
        map['sendNumNewerVersionsIfZero'],
        pulumi.decodeBool,
      ),
      sizeAboveBytes: pulumi.decodeOptionalInput(
        map['sizeAboveBytes'],
        pulumi.decodeInt,
      ),
      sizeBelowBytes: pulumi.decodeOptionalInput(
        map['sizeBelowBytes'],
        pulumi.decodeInt,
      ),
      withState: pulumi.decodeOptionalInput(
        map['withState'],
        pulumi.decodeString,
      ),
    );
  }
}
