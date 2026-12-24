// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'last_run_error_status_code_enum_value.dart';

/// Definition of LastRunErrorStatus
class const LastRunErrorStatus({
  /// &lt;p&gt;Specifies whether any account- or bucket-level access errors occurred when the job ran. For a recurring job, this value indicates the error status of the job's most recent run. Possible values are:&lt;/p&gt; &lt;ul&gt;&lt;li&gt;&lt;p&gt;ERROR - One or more errors occurred. Amazon Macie didn't process all the data specified for the job.&lt;/p&gt;&lt;/li&gt; &lt;li&gt;&lt;p&gt;NONE - No errors occurred. Macie processed all the data specified for the job.&lt;/p&gt;&lt;/li&gt;&lt;/ul&gt;
  final pulumi.Input<LastRunErrorStatusCodeEnumValue?>? code,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'code':
          ?pulumi.Input.mapOptionalInputValue<
            LastRunErrorStatusCodeEnumValue,
            Map<String, dynamic>
          >(code, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeOptionalObjectInput(
        map['code'],
        LastRunErrorStatusCodeEnumValue.fromMap,
      ),
    );
  }
}
