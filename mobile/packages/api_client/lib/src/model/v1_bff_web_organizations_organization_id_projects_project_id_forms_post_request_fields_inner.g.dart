// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
    _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text =
    const V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
        ._('text');
const V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
    _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number =
    const V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
        ._('number');

V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
    _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValueOf(
        String name) {
  switch (name) {
    case 'text':
      return _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text;
    case 'number':
      return _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number;
    default:
      throw new ArgumentError(name);
  }
}

final BuiltSet<
        V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>
    _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValues =
    new BuiltSet<
        V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>(const <V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>[
  _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text,
  _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number,
]);

Serializer<
        V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>
    _$v1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer =
    new _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer();

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer
    implements
        PrimitiveSerializer<
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'text': 'text',
    'number': 'number',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'text': 'text',
    'number': 'number',
  };

  @override
  final Iterable<Type> types = const <Type>[
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
  ];
  @override
  final String wireName =
      'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum';

  @override
  Object serialize(
          Serializers serializers,
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
              object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
      deserialize(Serializers serializers, Object serialized,
              {FullType specifiedType = FullType.unspecified}) =>
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
              .valueOf(_fromWire[serialized] ??
                  (serialized is String ? serialized : ''));
}

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
    extends V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner {
  @override
  final String? name;
  @override
  final bool? mandatory;
  @override
  final V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
      type;

  factory _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner(
          [void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder)?
              updates]) =>
      (new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder()
            ..update(updates))
          ._build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner._(
      {this.name, this.mandatory, this.type})
      : super._();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
      rebuild(
              void Function(
                      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder
      toBuilder() =>
          new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner &&
        name == other.name &&
        mandatory == other.mandatory &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, mandatory.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner')
          ..add('name', name)
          ..add('mandatory', mandatory)
          ..add('type', type))
        .toString();
  }
}

class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder
    implements
        Builder<
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner,
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder> {
  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner?
      _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  bool? _mandatory;
  bool? get mandatory => _$this._mandatory;
  set mandatory(bool? mandatory) => _$this._mandatory = mandatory;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
      _type;
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
      get type => _$this._type;
  set type(
          V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
              type) =>
      _$this._type = type;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder() {
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
        ._defaults(this);
  }

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _name = $v.name;
      _mandatory = $v.mandatory;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner;
  }

  @override
  void update(
      void Function(
              V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
      build() => _build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
      _build() {
    final _$result = _$v ??
        new _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
            ._(
          name: name,
          mandatory: mandatory,
          type: type,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
