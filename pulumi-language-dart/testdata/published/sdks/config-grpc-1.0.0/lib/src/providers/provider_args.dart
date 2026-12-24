import 'package:pulumi/pulumi.dart' as pulumi;

import '../index/tbool1.dart';
import '../index/tbool2.dart';
import '../index/tbool3.dart';
import '../index/tint1.dart';
import '../index/tint2.dart';
import '../index/tint3.dart';
import '../index/tnum1.dart';
import '../index/tnum2.dart';
import '../index/tnum3.dart';
import '../index/tsecret_bool1.dart';
import '../index/tsecret_bool2.dart';
import '../index/tsecret_bool3.dart';
import '../index/tsecret_int1.dart';
import '../index/tsecret_int2.dart';
import '../index/tsecret_int3.dart';
import '../index/tsecret_num1.dart';
import '../index/tsecret_num2.dart';
import '../index/tsecret_num3.dart';
import '../index/tsecret_string1.dart';
import '../index/tsecret_string2.dart';
import '../index/tsecret_string3.dart';
import '../index/tstring1.dart';
import '../index/tstring2.dart';
import '../index/tstring3.dart';

/// {@template pulumi_providers_provider_args_doc}
/// The set of arguments for Provider.
/// {@endtemplate}
/// {@macro pulumi_providers_provider_args_doc}
class const ProviderArgs({
  final pulumi.Input<bool?>? bool1,
  final pulumi.Input<bool?>? bool2,
  final pulumi.Input<bool?>? bool3,
  final pulumi.Input<int?>? int1,
  final pulumi.Input<int?>? int2,
  final pulumi.Input<int?>? int3,
  final pulumi.Input<List<bool>?>? listBool1,
  final pulumi.Input<List<bool>?>? listBool2,
  final pulumi.Input<List<bool>?>? listBool3,
  final pulumi.Input<List<int>?>? listInt1,
  final pulumi.Input<List<int>?>? listInt2,
  final pulumi.Input<List<int>?>? listInt3,
  final pulumi.Input<List<double>?>? listNum1,
  final pulumi.Input<List<double>?>? listNum2,
  final pulumi.Input<List<double>?>? listNum3,
  final pulumi.Input<List<bool>?>? listSecretBool1,
  final pulumi.Input<List<bool>?>? listSecretBool2,
  final pulumi.Input<List<bool>?>? listSecretBool3,
  final pulumi.Input<List<int>?>? listSecretInt1,
  final pulumi.Input<List<int>?>? listSecretInt2,
  final pulumi.Input<List<int>?>? listSecretInt3,
  final pulumi.Input<List<double>?>? listSecretNum1,
  final pulumi.Input<List<double>?>? listSecretNum2,
  final pulumi.Input<List<double>?>? listSecretNum3,
  final pulumi.Input<List<String>?>? listSecretString1,
  final pulumi.Input<List<String>?>? listSecretString2,
  final pulumi.Input<List<String>?>? listSecretString3,
  final pulumi.Input<List<String>?>? listString1,
  final pulumi.Input<List<String>?>? listString2,
  final pulumi.Input<List<String>?>? listString3,
  final pulumi.Input<Map<String, bool>?>? mapBool1,
  final pulumi.Input<Map<String, bool>?>? mapBool2,
  final pulumi.Input<Map<String, bool>?>? mapBool3,
  final pulumi.Input<Map<String, int>?>? mapInt1,
  final pulumi.Input<Map<String, int>?>? mapInt2,
  final pulumi.Input<Map<String, int>?>? mapInt3,
  final pulumi.Input<Map<String, double>?>? mapNum1,
  final pulumi.Input<Map<String, double>?>? mapNum2,
  final pulumi.Input<Map<String, double>?>? mapNum3,
  final pulumi.Input<Map<String, bool>?>? mapSecretBool1,
  final pulumi.Input<Map<String, bool>?>? mapSecretBool2,
  final pulumi.Input<Map<String, bool>?>? mapSecretBool3,
  final pulumi.Input<Map<String, int>?>? mapSecretInt1,
  final pulumi.Input<Map<String, int>?>? mapSecretInt2,
  final pulumi.Input<Map<String, int>?>? mapSecretInt3,
  final pulumi.Input<Map<String, double>?>? mapSecretNum1,
  final pulumi.Input<Map<String, double>?>? mapSecretNum2,
  final pulumi.Input<Map<String, double>?>? mapSecretNum3,
  final pulumi.Input<Map<String, String>?>? mapSecretString1,
  final pulumi.Input<Map<String, String>?>? mapSecretString2,
  final pulumi.Input<Map<String, String>?>? mapSecretString3,
  final pulumi.Input<Map<String, String>?>? mapString1,
  final pulumi.Input<Map<String, String>?>? mapString2,
  final pulumi.Input<Map<String, String>?>? mapString3,
  final pulumi.Input<double?>? num1,
  final pulumi.Input<double?>? num2,
  final pulumi.Input<double?>? num3,
  final pulumi.Input<Tbool1?>? objBool1,
  final pulumi.Input<Tbool2?>? objBool2,
  final pulumi.Input<Tbool3?>? objBool3,
  final pulumi.Input<Tint1?>? objInt1,
  final pulumi.Input<Tint2?>? objInt2,
  final pulumi.Input<Tint3?>? objInt3,
  final pulumi.Input<Tnum1?>? objNum1,
  final pulumi.Input<Tnum2?>? objNum2,
  final pulumi.Input<Tnum3?>? objNum3,
  final pulumi.Input<TsecretBool1?>? objSecretBool1,
  final pulumi.Input<TsecretBool2?>? objSecretBool2,
  final pulumi.Input<TsecretBool3?>? objSecretBool3,
  final pulumi.Input<TsecretInt1?>? objSecretInt1,
  final pulumi.Input<TsecretInt2?>? objSecretInt2,
  final pulumi.Input<TsecretInt3?>? objSecretInt3,
  final pulumi.Input<TsecretNum1?>? objSecretNum1,
  final pulumi.Input<TsecretNum2?>? objSecretNum2,
  final pulumi.Input<TsecretNum3?>? objSecretNum3,
  final pulumi.Input<TsecretString1?>? objSecretString1,
  final pulumi.Input<TsecretString2?>? objSecretString2,
  final pulumi.Input<TsecretString3?>? objSecretString3,
  final pulumi.Input<Tstring1?>? objString1,
  final pulumi.Input<Tstring2?>? objString2,
  final pulumi.Input<Tstring3?>? objString3,
  final pulumi.Input<bool?>? secretBool1,
  final pulumi.Input<bool?>? secretBool2,
  final pulumi.Input<bool?>? secretBool3,
  final pulumi.Input<int?>? secretInt1,
  final pulumi.Input<int?>? secretInt2,
  final pulumi.Input<int?>? secretInt3,
  final pulumi.Input<double?>? secretNum1,
  final pulumi.Input<double?>? secretNum2,
  final pulumi.Input<double?>? secretNum3,
  final pulumi.Input<String?>? secretString1,
  final pulumi.Input<String?>? secretString2,
  final pulumi.Input<String?>? secretString3,
  final pulumi.Input<String?>? string1,
  final pulumi.Input<String?>? string2,
  final pulumi.Input<String?>? string3,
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
      'objBool1':
          ?pulumi.Input.mapOptionalInputValue<Tbool1, Map<String, dynamic>>(
            objBool1,
            (value) => value.toMap(),
          ),
      'objBool2':
          ?pulumi.Input.mapOptionalInputValue<Tbool2, Map<String, dynamic>>(
            objBool2,
            (value) => value.toMap(),
          ),
      'objBool3':
          ?pulumi.Input.mapOptionalInputValue<Tbool3, Map<String, dynamic>>(
            objBool3,
            (value) => value.toMap(),
          ),
      'objInt1':
          ?pulumi.Input.mapOptionalInputValue<Tint1, Map<String, dynamic>>(
            objInt1,
            (value) => value.toMap(),
          ),
      'objInt2':
          ?pulumi.Input.mapOptionalInputValue<Tint2, Map<String, dynamic>>(
            objInt2,
            (value) => value.toMap(),
          ),
      'objInt3':
          ?pulumi.Input.mapOptionalInputValue<Tint3, Map<String, dynamic>>(
            objInt3,
            (value) => value.toMap(),
          ),
      'objNum1':
          ?pulumi.Input.mapOptionalInputValue<Tnum1, Map<String, dynamic>>(
            objNum1,
            (value) => value.toMap(),
          ),
      'objNum2':
          ?pulumi.Input.mapOptionalInputValue<Tnum2, Map<String, dynamic>>(
            objNum2,
            (value) => value.toMap(),
          ),
      'objNum3':
          ?pulumi.Input.mapOptionalInputValue<Tnum3, Map<String, dynamic>>(
            objNum3,
            (value) => value.toMap(),
          ),
      'objSecretBool1':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretBool1,
            Map<String, dynamic>
          >(objSecretBool1, (value) => value.toMap()),
      'objSecretBool2':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretBool2,
            Map<String, dynamic>
          >(objSecretBool2, (value) => value.toMap()),
      'objSecretBool3':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretBool3,
            Map<String, dynamic>
          >(objSecretBool3, (value) => value.toMap()),
      'objSecretInt1':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretInt1,
            Map<String, dynamic>
          >(objSecretInt1, (value) => value.toMap()),
      'objSecretInt2':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretInt2,
            Map<String, dynamic>
          >(objSecretInt2, (value) => value.toMap()),
      'objSecretInt3':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretInt3,
            Map<String, dynamic>
          >(objSecretInt3, (value) => value.toMap()),
      'objSecretNum1':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretNum1,
            Map<String, dynamic>
          >(objSecretNum1, (value) => value.toMap()),
      'objSecretNum2':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretNum2,
            Map<String, dynamic>
          >(objSecretNum2, (value) => value.toMap()),
      'objSecretNum3':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretNum3,
            Map<String, dynamic>
          >(objSecretNum3, (value) => value.toMap()),
      'objSecretString1':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretString1,
            Map<String, dynamic>
          >(objSecretString1, (value) => value.toMap()),
      'objSecretString2':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretString2,
            Map<String, dynamic>
          >(objSecretString2, (value) => value.toMap()),
      'objSecretString3':
          ?pulumi.Input.mapOptionalInputValue<
            TsecretString3,
            Map<String, dynamic>
          >(objSecretString3, (value) => value.toMap()),
      'objString1':
          ?pulumi.Input.mapOptionalInputValue<Tstring1, Map<String, dynamic>>(
            objString1,
            (value) => value.toMap(),
          ),
      'objString2':
          ?pulumi.Input.mapOptionalInputValue<Tstring2, Map<String, dynamic>>(
            objString2,
            (value) => value.toMap(),
          ),
      'objString3':
          ?pulumi.Input.mapOptionalInputValue<Tstring3, Map<String, dynamic>>(
            objString3,
            (value) => value.toMap(),
          ),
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
      bool1: pulumi.decodeOptionalInput(map['bool1'], pulumi.decodeBool),
      bool2: pulumi.decodeOptionalInput(map['bool2'], pulumi.decodeBool),
      bool3: pulumi.decodeOptionalInput(map['bool3'], pulumi.decodeBool),
      int1: pulumi.decodeOptionalInput(map['int1'], pulumi.decodeInt),
      int2: pulumi.decodeOptionalInput(map['int2'], pulumi.decodeInt),
      int3: pulumi.decodeOptionalInput(map['int3'], pulumi.decodeInt),
      listBool1: pulumi.decodeOptionalInput(
        map['listBool1'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listBool2: pulumi.decodeOptionalInput(
        map['listBool2'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listBool3: pulumi.decodeOptionalInput(
        map['listBool3'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listInt1: pulumi.decodeOptionalInput(
        map['listInt1'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listInt2: pulumi.decodeOptionalInput(
        map['listInt2'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listInt3: pulumi.decodeOptionalInput(
        map['listInt3'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listNum1: pulumi.decodeOptionalInput(
        map['listNum1'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listNum2: pulumi.decodeOptionalInput(
        map['listNum2'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listNum3: pulumi.decodeOptionalInput(
        map['listNum3'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretBool1: pulumi.decodeOptionalInput(
        map['listSecretBool1'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listSecretBool2: pulumi.decodeOptionalInput(
        map['listSecretBool2'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listSecretBool3: pulumi.decodeOptionalInput(
        map['listSecretBool3'],
        (value) => pulumi.decodeList(value, pulumi.decodeBool),
      ),
      listSecretInt1: pulumi.decodeOptionalInput(
        map['listSecretInt1'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listSecretInt2: pulumi.decodeOptionalInput(
        map['listSecretInt2'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listSecretInt3: pulumi.decodeOptionalInput(
        map['listSecretInt3'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
      listSecretNum1: pulumi.decodeOptionalInput(
        map['listSecretNum1'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretNum2: pulumi.decodeOptionalInput(
        map['listSecretNum2'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretNum3: pulumi.decodeOptionalInput(
        map['listSecretNum3'],
        (value) => pulumi.decodeList(value, pulumi.decodeNumber),
      ),
      listSecretString1: pulumi.decodeOptionalInput(
        map['listSecretString1'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listSecretString2: pulumi.decodeOptionalInput(
        map['listSecretString2'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listSecretString3: pulumi.decodeOptionalInput(
        map['listSecretString3'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listString1: pulumi.decodeOptionalInput(
        map['listString1'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listString2: pulumi.decodeOptionalInput(
        map['listString2'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      listString3: pulumi.decodeOptionalInput(
        map['listString3'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      mapBool1: pulumi.decodeOptionalInput(
        map['mapBool1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapBool2: pulumi.decodeOptionalInput(
        map['mapBool2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapBool3: pulumi.decodeOptionalInput(
        map['mapBool3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapInt1: pulumi.decodeOptionalInput(
        map['mapInt1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapInt2: pulumi.decodeOptionalInput(
        map['mapInt2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapInt3: pulumi.decodeOptionalInput(
        map['mapInt3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapNum1: pulumi.decodeOptionalInput(
        map['mapNum1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapNum2: pulumi.decodeOptionalInput(
        map['mapNum2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapNum3: pulumi.decodeOptionalInput(
        map['mapNum3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretBool1: pulumi.decodeOptionalInput(
        map['mapSecretBool1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapSecretBool2: pulumi.decodeOptionalInput(
        map['mapSecretBool2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapSecretBool3: pulumi.decodeOptionalInput(
        map['mapSecretBool3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeBool),
      ),
      mapSecretInt1: pulumi.decodeOptionalInput(
        map['mapSecretInt1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapSecretInt2: pulumi.decodeOptionalInput(
        map['mapSecretInt2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapSecretInt3: pulumi.decodeOptionalInput(
        map['mapSecretInt3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      mapSecretNum1: pulumi.decodeOptionalInput(
        map['mapSecretNum1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretNum2: pulumi.decodeOptionalInput(
        map['mapSecretNum2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretNum3: pulumi.decodeOptionalInput(
        map['mapSecretNum3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeNumber),
      ),
      mapSecretString1: pulumi.decodeOptionalInput(
        map['mapSecretString1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapSecretString2: pulumi.decodeOptionalInput(
        map['mapSecretString2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapSecretString3: pulumi.decodeOptionalInput(
        map['mapSecretString3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapString1: pulumi.decodeOptionalInput(
        map['mapString1'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapString2: pulumi.decodeOptionalInput(
        map['mapString2'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mapString3: pulumi.decodeOptionalInput(
        map['mapString3'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      num1: pulumi.decodeOptionalInput(map['num1'], pulumi.decodeNumber),
      num2: pulumi.decodeOptionalInput(map['num2'], pulumi.decodeNumber),
      num3: pulumi.decodeOptionalInput(map['num3'], pulumi.decodeNumber),
      objBool1: pulumi.decodeOptionalObjectInput(
        map['objBool1'],
        Tbool1.fromMap,
      ),
      objBool2: pulumi.decodeOptionalObjectInput(
        map['objBool2'],
        Tbool2.fromMap,
      ),
      objBool3: pulumi.decodeOptionalObjectInput(
        map['objBool3'],
        Tbool3.fromMap,
      ),
      objInt1: pulumi.decodeOptionalObjectInput(map['objInt1'], Tint1.fromMap),
      objInt2: pulumi.decodeOptionalObjectInput(map['objInt2'], Tint2.fromMap),
      objInt3: pulumi.decodeOptionalObjectInput(map['objInt3'], Tint3.fromMap),
      objNum1: pulumi.decodeOptionalObjectInput(map['objNum1'], Tnum1.fromMap),
      objNum2: pulumi.decodeOptionalObjectInput(map['objNum2'], Tnum2.fromMap),
      objNum3: pulumi.decodeOptionalObjectInput(map['objNum3'], Tnum3.fromMap),
      objSecretBool1: pulumi.decodeOptionalObjectInput(
        map['objSecretBool1'],
        TsecretBool1.fromMap,
      ),
      objSecretBool2: pulumi.decodeOptionalObjectInput(
        map['objSecretBool2'],
        TsecretBool2.fromMap,
      ),
      objSecretBool3: pulumi.decodeOptionalObjectInput(
        map['objSecretBool3'],
        TsecretBool3.fromMap,
      ),
      objSecretInt1: pulumi.decodeOptionalObjectInput(
        map['objSecretInt1'],
        TsecretInt1.fromMap,
      ),
      objSecretInt2: pulumi.decodeOptionalObjectInput(
        map['objSecretInt2'],
        TsecretInt2.fromMap,
      ),
      objSecretInt3: pulumi.decodeOptionalObjectInput(
        map['objSecretInt3'],
        TsecretInt3.fromMap,
      ),
      objSecretNum1: pulumi.decodeOptionalObjectInput(
        map['objSecretNum1'],
        TsecretNum1.fromMap,
      ),
      objSecretNum2: pulumi.decodeOptionalObjectInput(
        map['objSecretNum2'],
        TsecretNum2.fromMap,
      ),
      objSecretNum3: pulumi.decodeOptionalObjectInput(
        map['objSecretNum3'],
        TsecretNum3.fromMap,
      ),
      objSecretString1: pulumi.decodeOptionalObjectInput(
        map['objSecretString1'],
        TsecretString1.fromMap,
      ),
      objSecretString2: pulumi.decodeOptionalObjectInput(
        map['objSecretString2'],
        TsecretString2.fromMap,
      ),
      objSecretString3: pulumi.decodeOptionalObjectInput(
        map['objSecretString3'],
        TsecretString3.fromMap,
      ),
      objString1: pulumi.decodeOptionalObjectInput(
        map['objString1'],
        Tstring1.fromMap,
      ),
      objString2: pulumi.decodeOptionalObjectInput(
        map['objString2'],
        Tstring2.fromMap,
      ),
      objString3: pulumi.decodeOptionalObjectInput(
        map['objString3'],
        Tstring3.fromMap,
      ),
      secretBool1: pulumi.decodeOptionalInput(
        map['secretBool1'],
        pulumi.decodeBool,
      ),
      secretBool2: pulumi.decodeOptionalInput(
        map['secretBool2'],
        pulumi.decodeBool,
      ),
      secretBool3: pulumi.decodeOptionalInput(
        map['secretBool3'],
        pulumi.decodeBool,
      ),
      secretInt1: pulumi.decodeOptionalInput(
        map['secretInt1'],
        pulumi.decodeInt,
      ),
      secretInt2: pulumi.decodeOptionalInput(
        map['secretInt2'],
        pulumi.decodeInt,
      ),
      secretInt3: pulumi.decodeOptionalInput(
        map['secretInt3'],
        pulumi.decodeInt,
      ),
      secretNum1: pulumi.decodeOptionalInput(
        map['secretNum1'],
        pulumi.decodeNumber,
      ),
      secretNum2: pulumi.decodeOptionalInput(
        map['secretNum2'],
        pulumi.decodeNumber,
      ),
      secretNum3: pulumi.decodeOptionalInput(
        map['secretNum3'],
        pulumi.decodeNumber,
      ),
      secretString1: pulumi.decodeOptionalInput(
        map['secretString1'],
        pulumi.decodeString,
      ),
      secretString2: pulumi.decodeOptionalInput(
        map['secretString2'],
        pulumi.decodeString,
      ),
      secretString3: pulumi.decodeOptionalInput(
        map['secretString3'],
        pulumi.decodeString,
      ),
      string1: pulumi.decodeOptionalInput(map['string1'], pulumi.decodeString),
      string2: pulumi.decodeOptionalInput(map['string2'], pulumi.decodeString),
      string3: pulumi.decodeOptionalInput(map['string3'], pulumi.decodeString),
    );
  }
}
