// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetBucketLifecycleRuleCondition({
  /// Minimum age of an object in days to satisfy this condition.
  required final pulumi.Input<int> age,

  /// Creation date of an object in RFC 3339 (e.g. 2017-06-13) to satisfy this condition.
  required final pulumi.Input<String> createdBefore,

  /// Creation date of an object in RFC 3339 (e.g. 2017-06-13) to satisfy this condition.
  required final pulumi.Input<String> customTimeBefore,

  /// Number of days elapsed since the user-specified timestamp set on an object.
  required final pulumi.Input<int> daysSinceCustomTime,

  /// Number of days elapsed since the noncurrent timestamp of an object. This
  /// condition is relevant only for versioned objects.
  required final pulumi.Input<int> daysSinceNoncurrentTime,

  /// One or more matching name prefixes to satisfy this condition.
  required final pulumi.Input<List<String>> matchesPrefixes,

  /// Storage Class of objects to satisfy this condition. Supported values include: MULTI_REGIONAL, REGIONAL, NEARLINE, COLDLINE, ARCHIVE, STANDARD, DURABLE_REDUCED_AVAILABILITY.
  required final pulumi.Input<List<String>> matchesStorageClasses,

  /// One or more matching name suffixes to satisfy this condition.
  required final pulumi.Input<List<String>> matchesSuffixes,

  /// Creation date of an object in RFC 3339 (e.g. 2017-06-13) to satisfy this condition.
  required final pulumi.Input<String> noncurrentTimeBefore,

  /// Relevant only for versioned objects. The number of newer versions of an object to satisfy this condition.
  required final pulumi.Input<int> numNewerVersions,

  /// While set true, age value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the age field. It can be used alone or together with age.
  required final pulumi.Input<bool> sendAgeIfZero,

  /// While set true, daysSinceCustomTime value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the daysSinceCustomTime field. It can be used alone or together with days_since_custom_time.
  required final pulumi.Input<bool> sendDaysSinceCustomTimeIfZero,

  /// While set true, daysSinceNoncurrentTime value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the daysSinceNoncurrentTime field. It can be used alone or together with days_since_noncurrent_time.
  required final pulumi.Input<bool> sendDaysSinceNoncurrentTimeIfZero,

  /// While set true, numNewerVersions value will be sent in the request even for zero value of the field. This field is only useful for setting 0 value to the numNewerVersions field. It can be used alone or together with num_newer_versions.
  required final pulumi.Input<bool> sendNumNewerVersionsIfZero,

  /// Objects having a size greater than this value in bytes will be matched.
  required final pulumi.Input<int> sizeAboveBytes,

  /// Objects having a size less than this value in bytes will be matched.
  required final pulumi.Input<int> sizeBelowBytes,

  /// Match to live and/or archived objects. Unversioned buckets have only live objects. Supported values include: "LIVE", "ARCHIVED", "ANY".
  required final pulumi.Input<String> withState,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'age': age,
      'createdBefore': createdBefore,
      'customTimeBefore': customTimeBefore,
      'daysSinceCustomTime': daysSinceCustomTime,
      'daysSinceNoncurrentTime': daysSinceNoncurrentTime,
      'matchesPrefixes': matchesPrefixes,
      'matchesStorageClasses': matchesStorageClasses,
      'matchesSuffixes': matchesSuffixes,
      'noncurrentTimeBefore': noncurrentTimeBefore,
      'numNewerVersions': numNewerVersions,
      'sendAgeIfZero': sendAgeIfZero,
      'sendDaysSinceCustomTimeIfZero': sendDaysSinceCustomTimeIfZero,
      'sendDaysSinceNoncurrentTimeIfZero': sendDaysSinceNoncurrentTimeIfZero,
      'sendNumNewerVersionsIfZero': sendNumNewerVersionsIfZero,
      'sizeAboveBytes': sizeAboveBytes,
      'sizeBelowBytes': sizeBelowBytes,
      'withState': withState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      age: pulumi.decodeInput(map['age'], pulumi.decodeInt),
      createdBefore: pulumi.decodeInput(
        map['createdBefore'],
        pulumi.decodeString,
      ),
      customTimeBefore: pulumi.decodeInput(
        map['customTimeBefore'],
        pulumi.decodeString,
      ),
      daysSinceCustomTime: pulumi.decodeInput(
        map['daysSinceCustomTime'],
        pulumi.decodeInt,
      ),
      daysSinceNoncurrentTime: pulumi.decodeInput(
        map['daysSinceNoncurrentTime'],
        pulumi.decodeInt,
      ),
      matchesPrefixes: pulumi.decodeInput(
        map['matchesPrefixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchesStorageClasses: pulumi.decodeInput(
        map['matchesStorageClasses'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      matchesSuffixes: pulumi.decodeInput(
        map['matchesSuffixes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      noncurrentTimeBefore: pulumi.decodeInput(
        map['noncurrentTimeBefore'],
        pulumi.decodeString,
      ),
      numNewerVersions: pulumi.decodeInput(
        map['numNewerVersions'],
        pulumi.decodeInt,
      ),
      sendAgeIfZero: pulumi.decodeInput(
        map['sendAgeIfZero'],
        pulumi.decodeBool,
      ),
      sendDaysSinceCustomTimeIfZero: pulumi.decodeInput(
        map['sendDaysSinceCustomTimeIfZero'],
        pulumi.decodeBool,
      ),
      sendDaysSinceNoncurrentTimeIfZero: pulumi.decodeInput(
        map['sendDaysSinceNoncurrentTimeIfZero'],
        pulumi.decodeBool,
      ),
      sendNumNewerVersionsIfZero: pulumi.decodeInput(
        map['sendNumNewerVersionsIfZero'],
        pulumi.decodeBool,
      ),
      sizeAboveBytes: pulumi.decodeInput(
        map['sizeAboveBytes'],
        pulumi.decodeInt,
      ),
      sizeBelowBytes: pulumi.decodeInput(
        map['sizeBelowBytes'],
        pulumi.decodeInt,
      ),
      withState: pulumi.decodeInput(map['withState'], pulumi.decodeString),
    );
  }
}
