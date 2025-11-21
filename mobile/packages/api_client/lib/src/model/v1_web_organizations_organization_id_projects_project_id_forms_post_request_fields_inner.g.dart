// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_web_organizations_organization_id_projects_project_id_forms_post_request_fields_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
    _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text =
    const V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
        ._('text');
const V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
    _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number =
    const V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
        ._('number');

V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
    _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValueOf(
        String name) {
  switch (name) {
    case 'text':
      return _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text;
    case 'number':
      return _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number;
    default:
      throw new ArgumentError(name);
  }
}

final BuiltSet<
        V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>
    _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumValues =
    new BuiltSet<
        V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>(const <V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>[
  _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_text,
  _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum_number,
]);

Serializer<
        V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum>
    _$v1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer =
    new _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer();

class _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnumSerializer
    implements
        PrimitiveSerializer<
            V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum> {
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
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
  ];
  @override
  final String wireName =
      'V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum';

  @override
  Object serialize(
          Serializers serializers,
          V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
              object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
      deserialize(Serializers serializers, Object serialized,
              {FullType specifiedType = FullType.unspecified}) =>
          V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum
              .valueOf(_fromWire[serialized] ??
                  (serialized is String ? serialized : ''));
}

class _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
    extends V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner {
  @override
  final String? name;
  @override
  final bool? mandatory;
  @override
  final V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
      type;

  factory _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner(
          [void Function(
                  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder)?
              updates]) =>
      (new V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder()
            ..update(updates))
          ._build();

  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner._(
      {this.name, this.mandatory, this.type})
      : super._();

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
      rebuild(
              void Function(
                      V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder
      toBuilder() =>
          new V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner &&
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
            r'V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner')
          ..add('name', name)
          ..add('mandatory', mandatory)
          ..add('type', type))
        .toString();
  }
}

class V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder
    implements
        Builder<
            V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner,
            V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder> {
  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner?
      _$v;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  bool? _mandatory;
  bool? get mandatory => _$this._mandatory;
  set mandatory(bool? mandatory) => _$this._mandatory = mandatory;

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
      _type;
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
      get type => _$this._type;
  set type(
          V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerTypeEnum?
              type) =>
      _$this._type = type;

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder() {
    V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
        ._defaults(this);
  }

  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder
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
      V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner;
  }

  @override
  void update(
      void Function(
              V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
      build() => _build();

  _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
      _build() {
    final _$result = _$v ??
        new _$V1WebOrganizationsOrganizationIdProjectsProjectIdFormsPostRequestFieldsInner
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
