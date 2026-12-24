import 'package:pulumi/pulumi.dart' as pulumi;

import 'tbool1.dart';
import 'tbool2.dart';
import 'tbool3.dart';
import 'tint1.dart';
import 'tint2.dart';
import 'tint3.dart';
import 'tnum1.dart';
import 'tnum2.dart';
import 'tnum3.dart';
import 'tsecret_bool1.dart';
import 'tsecret_bool2.dart';
import 'tsecret_bool3.dart';
import 'tsecret_int1.dart';
import 'tsecret_int2.dart';
import 'tsecret_int3.dart';
import 'tsecret_num1.dart';
import 'tsecret_num2.dart';
import 'tsecret_num3.dart';
import 'tsecret_string1.dart';
import 'tsecret_string2.dart';
import 'tsecret_string3.dart';
import 'tstring1.dart';
import 'tstring2.dart';
import 'tstring3.dart';

/// Result data returned by toSecret.
class const ToSecretResult({
  final bool? bool1,
  final bool? bool2,
  final bool? bool3,
  final int? int1,
  final int? int2,
  final int? int3,
  final List<bool>? listBool1,
  final List<bool>? listBool2,
  final List<bool>? listBool3,
  final List<int>? listInt1,
  final List<int>? listInt2,
  final List<int>? listInt3,
  final List<double>? listNum1,
  final List<double>? listNum2,
  final List<double>? listNum3,
  final List<bool>? listSecretBool1,
  final List<bool>? listSecretBool2,
  final List<bool>? listSecretBool3,
  final List<int>? listSecretInt1,
  final List<int>? listSecretInt2,
  final List<int>? listSecretInt3,
  final List<double>? listSecretNum1,
  final List<double>? listSecretNum2,
  final List<double>? listSecretNum3,
  final List<String>? listSecretString1,
  final List<String>? listSecretString2,
  final List<String>? listSecretString3,
  final List<String>? listString1,
  final List<String>? listString2,
  final List<String>? listString3,
  final Map<String, bool>? mapBool1,
  final Map<String, bool>? mapBool2,
  final Map<String, bool>? mapBool3,
  final Map<String, int>? mapInt1,
  final Map<String, int>? mapInt2,
  final Map<String, int>? mapInt3,
  final Map<String, double>? mapNum1,
  final Map<String, double>? mapNum2,
  final Map<String, double>? mapNum3,
  final Map<String, bool>? mapSecretBool1,
  final Map<String, bool>? mapSecretBool2,
  final Map<String, bool>? mapSecretBool3,
  final Map<String, int>? mapSecretInt1,
  final Map<String, int>? mapSecretInt2,
  final Map<String, int>? mapSecretInt3,
  final Map<String, double>? mapSecretNum1,
  final Map<String, double>? mapSecretNum2,
  final Map<String, double>? mapSecretNum3,
  final Map<String, String>? mapSecretString1,
  final Map<String, String>? mapSecretString2,
  final Map<String, String>? mapSecretString3,
  final Map<String, String>? mapString1,
  final Map<String, String>? mapString2,
  final Map<String, String>? mapString3,
  final double? num1,
  final double? num2,
  final double? num3,
  final Tbool1? objBool1,
  final Tbool2? objBool2,
  final Tbool3? objBool3,
  final Tint1? objInt1,
  final Tint2? objInt2,
  final Tint3? objInt3,
  final Tnum1? objNum1,
  final Tnum2? objNum2,
  final Tnum3? objNum3,
  final TsecretBool1? objSecretBool1,
  final TsecretBool2? objSecretBool2,
  final TsecretBool3? objSecretBool3,
  final TsecretInt1? objSecretInt1,
  final TsecretInt2? objSecretInt2,
  final TsecretInt3? objSecretInt3,
  final TsecretNum1? objSecretNum1,
  final TsecretNum2? objSecretNum2,
  final TsecretNum3? objSecretNum3,
  final TsecretString1? objSecretString1,
  final TsecretString2? objSecretString2,
  final TsecretString3? objSecretString3,
  final Tstring1? objString1,
  final Tstring2? objString2,
  final Tstring3? objString3,
  final bool? secretBool1,
  final bool? secretBool2,
  final bool? secretBool3,
  final int? secretInt1,
  final int? secretInt2,
  final int? secretInt3,
  final double? secretNum1,
  final double? secretNum2,
  final double? secretNum3,
  final String? secretString1,
  final String? secretString2,
  final String? secretString3,
  final String? string1,
  final String? string2,
  final String? string3,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bool1': ?bool1,
      'bool2': ?bool2,
      'bool3': ?bool3,
      'int1': ?int1,
      'int2': ?int2,
      'int3': ?int3,
      'listBool1': ?listBool1,
      'listBool2': ?listBool2,
      'listBool3': ?listBool3,
      'listInt1': ?listInt1,
      'listInt2': ?listInt2,
      'listInt3': ?listInt3,
      'listNum1': ?listNum1,
      'listNum2': ?listNum2,
      'listNum3': ?listNum3,
      'listSecretBool1': ?listSecretBool1,
      'listSecretBool2': ?listSecretBool2,
      'listSecretBool3': ?listSecretBool3,
      'listSecretInt1': ?listSecretInt1,
      'listSecretInt2': ?listSecretInt2,
      'listSecretInt3': ?listSecretInt3,
      'listSecretNum1': ?listSecretNum1,
      'listSecretNum2': ?listSecretNum2,
      'listSecretNum3': ?listSecretNum3,
      'listSecretString1': ?listSecretString1,
      'listSecretString2': ?listSecretString2,
      'listSecretString3': ?listSecretString3,
      'listString1': ?listString1,
      'listString2': ?listString2,
      'listString3': ?listString3,
      'mapBool1': ?mapBool1,
      'mapBool2': ?mapBool2,
      'mapBool3': ?mapBool3,
      'mapInt1': ?mapInt1,
      'mapInt2': ?mapInt2,
      'mapInt3': ?mapInt3,
      'mapNum1': ?mapNum1,
      'mapNum2': ?mapNum2,
      'mapNum3': ?mapNum3,
      'mapSecretBool1': ?mapSecretBool1,
      'mapSecretBool2': ?mapSecretBool2,
      'mapSecretBool3': ?mapSecretBool3,
      'mapSecretInt1': ?mapSecretInt1,
      'mapSecretInt2': ?mapSecretInt2,
      'mapSecretInt3': ?mapSecretInt3,
      'mapSecretNum1': ?mapSecretNum1,
      'mapSecretNum2': ?mapSecretNum2,
      'mapSecretNum3': ?mapSecretNum3,
      'mapSecretString1': ?mapSecretString1,
      'mapSecretString2': ?mapSecretString2,
      'mapSecretString3': ?mapSecretString3,
      'mapString1': ?mapString1,
      'mapString2': ?mapString2,
      'mapString3': ?mapString3,
      'num1': ?num1,
      'num2': ?num2,
      'num3': ?num3,
      'objBool1': ?objBool1?.toMap(),
      'objBool2': ?objBool2?.toMap(),
      'objBool3': ?objBool3?.toMap(),
      'objInt1': ?objInt1?.toMap(),
      'objInt2': ?objInt2?.toMap(),
      'objInt3': ?objInt3?.toMap(),
      'objNum1': ?objNum1?.toMap(),
      'objNum2': ?objNum2?.toMap(),
      'objNum3': ?objNum3?.toMap(),
      'objSecretBool1': ?objSecretBool1?.toMap(),
      'objSecretBool2': ?objSecretBool2?.toMap(),
      'objSecretBool3': ?objSecretBool3?.toMap(),
      'objSecretInt1': ?objSecretInt1?.toMap(),
      'objSecretInt2': ?objSecretInt2?.toMap(),
      'objSecretInt3': ?objSecretInt3?.toMap(),
      'objSecretNum1': ?objSecretNum1?.toMap(),
      'objSecretNum2': ?objSecretNum2?.toMap(),
      'objSecretNum3': ?objSecretNum3?.toMap(),
      'objSecretString1': ?objSecretString1?.toMap(),
      'objSecretString2': ?objSecretString2?.toMap(),
      'objSecretString3': ?objSecretString3?.toMap(),
      'objString1': ?objString1?.toMap(),
      'objString2': ?objString2?.toMap(),
      'objString3': ?objString3?.toMap(),
      'secretBool1': ?secretBool1,
      'secretBool2': ?secretBool2,
      'secretBool3': ?secretBool3,
      'secretInt1': ?secretInt1,
      'secretInt2': ?secretInt2,
      'secretInt3': ?secretInt3,
      'secretNum1': ?secretNum1,
      'secretNum2': ?secretNum2,
      'secretNum3': ?secretNum3,
      'secretString1': ?secretString1,
      'secretString2': ?secretString2,
      'secretString3': ?secretString3,
      'string1': ?string1,
      'string2': ?string2,
      'string3': ?string3,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bool1: pulumi.decodeOptional(map['bool1'], pulumi.decodeBool),
      bool2: pulumi.decodeOptional(map['bool2'], pulumi.decodeBool),
      bool3: pulumi.decodeOptional(map['bool3'], pulumi.decodeBool),
      int1: pulumi.decodeOptional(map['int1'], pulumi.decodeInt),
      int2: pulumi.decodeOptional(map['int2'], pulumi.decodeInt),
      int3: pulumi.decodeOptional(map['int3'], pulumi.decodeInt),
      listBool1: pulumi.decodeOptional(
        map['listBool1'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listBool2: pulumi.decodeOptional(
        map['listBool2'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listBool3: pulumi.decodeOptional(
        map['listBool3'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listInt1: pulumi.decodeOptional(
        map['listInt1'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listInt2: pulumi.decodeOptional(
        map['listInt2'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listInt3: pulumi.decodeOptional(
        map['listInt3'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listNum1: pulumi.decodeOptional(
        map['listNum1'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listNum2: pulumi.decodeOptional(
        map['listNum2'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listNum3: pulumi.decodeOptional(
        map['listNum3'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretBool1: pulumi.decodeOptional(
        map['listSecretBool1'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listSecretBool2: pulumi.decodeOptional(
        map['listSecretBool2'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listSecretBool3: pulumi.decodeOptional(
        map['listSecretBool3'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listSecretInt1: pulumi.decodeOptional(
        map['listSecretInt1'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listSecretInt2: pulumi.decodeOptional(
        map['listSecretInt2'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listSecretInt3: pulumi.decodeOptional(
        map['listSecretInt3'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listSecretNum1: pulumi.decodeOptional(
        map['listSecretNum1'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretNum2: pulumi.decodeOptional(
        map['listSecretNum2'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretNum3: pulumi.decodeOptional(
        map['listSecretNum3'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretString1: pulumi.decodeOptional(
        map['listSecretString1'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listSecretString2: pulumi.decodeOptional(
        map['listSecretString2'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listSecretString3: pulumi.decodeOptional(
        map['listSecretString3'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listString1: pulumi.decodeOptional(
        map['listString1'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listString2: pulumi.decodeOptional(
        map['listString2'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listString3: pulumi.decodeOptional(
        map['listString3'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mapBool1: pulumi.decodeOptional(
        map['mapBool1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapBool2: pulumi.decodeOptional(
        map['mapBool2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapBool3: pulumi.decodeOptional(
        map['mapBool3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapInt1: pulumi.decodeOptional(
        map['mapInt1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapInt2: pulumi.decodeOptional(
        map['mapInt2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapInt3: pulumi.decodeOptional(
        map['mapInt3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapNum1: pulumi.decodeOptional(
        map['mapNum1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapNum2: pulumi.decodeOptional(
        map['mapNum2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapNum3: pulumi.decodeOptional(
        map['mapNum3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretBool1: pulumi.decodeOptional(
        map['mapSecretBool1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapSecretBool2: pulumi.decodeOptional(
        map['mapSecretBool2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapSecretBool3: pulumi.decodeOptional(
        map['mapSecretBool3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapSecretInt1: pulumi.decodeOptional(
        map['mapSecretInt1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapSecretInt2: pulumi.decodeOptional(
        map['mapSecretInt2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapSecretInt3: pulumi.decodeOptional(
        map['mapSecretInt3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapSecretNum1: pulumi.decodeOptional(
        map['mapSecretNum1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretNum2: pulumi.decodeOptional(
        map['mapSecretNum2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretNum3: pulumi.decodeOptional(
        map['mapSecretNum3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretString1: pulumi.decodeOptional(
        map['mapSecretString1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapSecretString2: pulumi.decodeOptional(
        map['mapSecretString2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapSecretString3: pulumi.decodeOptional(
        map['mapSecretString3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapString1: pulumi.decodeOptional(
        map['mapString1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapString2: pulumi.decodeOptional(
        map['mapString2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapString3: pulumi.decodeOptional(
        map['mapString3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      num1: pulumi.decodeOptional(map['num1'], pulumi.decodeNumber),
      num2: pulumi.decodeOptional(map['num2'], pulumi.decodeNumber),
      num3: pulumi.decodeOptional(map['num3'], pulumi.decodeNumber),
      objBool1: pulumi.decodeNullableObject(map['objBool1'], Tbool1.fromMap),
      objBool2: pulumi.decodeNullableObject(map['objBool2'], Tbool2.fromMap),
      objBool3: pulumi.decodeNullableObject(map['objBool3'], Tbool3.fromMap),
      objInt1: pulumi.decodeNullableObject(map['objInt1'], Tint1.fromMap),
      objInt2: pulumi.decodeNullableObject(map['objInt2'], Tint2.fromMap),
      objInt3: pulumi.decodeNullableObject(map['objInt3'], Tint3.fromMap),
      objNum1: pulumi.decodeNullableObject(map['objNum1'], Tnum1.fromMap),
      objNum2: pulumi.decodeNullableObject(map['objNum2'], Tnum2.fromMap),
      objNum3: pulumi.decodeNullableObject(map['objNum3'], Tnum3.fromMap),
      objSecretBool1: pulumi.decodeNullableObject(
        map['objSecretBool1'],
        TsecretBool1.fromMap,
      ),
      objSecretBool2: pulumi.decodeNullableObject(
        map['objSecretBool2'],
        TsecretBool2.fromMap,
      ),
      objSecretBool3: pulumi.decodeNullableObject(
        map['objSecretBool3'],
        TsecretBool3.fromMap,
      ),
      objSecretInt1: pulumi.decodeNullableObject(
        map['objSecretInt1'],
        TsecretInt1.fromMap,
      ),
      objSecretInt2: pulumi.decodeNullableObject(
        map['objSecretInt2'],
        TsecretInt2.fromMap,
      ),
      objSecretInt3: pulumi.decodeNullableObject(
        map['objSecretInt3'],
        TsecretInt3.fromMap,
      ),
      objSecretNum1: pulumi.decodeNullableObject(
        map['objSecretNum1'],
        TsecretNum1.fromMap,
      ),
      objSecretNum2: pulumi.decodeNullableObject(
        map['objSecretNum2'],
        TsecretNum2.fromMap,
      ),
      objSecretNum3: pulumi.decodeNullableObject(
        map['objSecretNum3'],
        TsecretNum3.fromMap,
      ),
      objSecretString1: pulumi.decodeNullableObject(
        map['objSecretString1'],
        TsecretString1.fromMap,
      ),
      objSecretString2: pulumi.decodeNullableObject(
        map['objSecretString2'],
        TsecretString2.fromMap,
      ),
      objSecretString3: pulumi.decodeNullableObject(
        map['objSecretString3'],
        TsecretString3.fromMap,
      ),
      objString1: pulumi.decodeNullableObject(
        map['objString1'],
        Tstring1.fromMap,
      ),
      objString2: pulumi.decodeNullableObject(
        map['objString2'],
        Tstring2.fromMap,
      ),
      objString3: pulumi.decodeNullableObject(
        map['objString3'],
        Tstring3.fromMap,
      ),
      secretBool1: pulumi.decodeOptional(map['secretBool1'], pulumi.decodeBool),
      secretBool2: pulumi.decodeOptional(map['secretBool2'], pulumi.decodeBool),
      secretBool3: pulumi.decodeOptional(map['secretBool3'], pulumi.decodeBool),
      secretInt1: pulumi.decodeOptional(map['secretInt1'], pulumi.decodeInt),
      secretInt2: pulumi.decodeOptional(map['secretInt2'], pulumi.decodeInt),
      secretInt3: pulumi.decodeOptional(map['secretInt3'], pulumi.decodeInt),
      secretNum1: pulumi.decodeOptional(map['secretNum1'], pulumi.decodeNumber),
      secretNum2: pulumi.decodeOptional(map['secretNum2'], pulumi.decodeNumber),
      secretNum3: pulumi.decodeOptional(map['secretNum3'], pulumi.decodeNumber),
      secretString1: pulumi.decodeOptional(
        map['secretString1'],
        pulumi.decodeString,
      ),
      secretString2: pulumi.decodeOptional(
        map['secretString2'],
        pulumi.decodeString,
      ),
      secretString3: pulumi.decodeOptional(
        map['secretString3'],
        pulumi.decodeString,
      ),
      string1: pulumi.decodeOptional(map['string1'], pulumi.decodeString),
      string2: pulumi.decodeOptional(map['string2'], pulumi.decodeString),
      string3: pulumi.decodeOptional(map['string3'], pulumi.decodeString),
    );
  }
}
