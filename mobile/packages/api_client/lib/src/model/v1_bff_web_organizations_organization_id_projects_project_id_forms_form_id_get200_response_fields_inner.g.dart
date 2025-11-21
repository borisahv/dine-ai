// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'v1_bff_web_organizations_organization_id_projects_project_id_forms_form_id_get200_response_fields_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
    extends V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner {
  @override
  final String? id;
  @override
  final String? name;
  @override
  final bool? mandatory;
  @override
  final String? type;

  factory _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner(
          [void Function(
                  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder)?
              updates]) =>
      (new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder()
            ..update(updates))
          ._build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner._(
      {this.id, this.name, this.mandatory, this.type})
      : super._();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
      rebuild(
              void Function(
                      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder)
                  updates) =>
          (toBuilder()..update(updates)).build();

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder
      toBuilder() =>
          new V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder()
            ..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other
            is V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner &&
        id == other.id &&
        name == other.name &&
        mandatory == other.mandatory &&
        type == other.type;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, mandatory.hashCode);
    _$hash = $jc(_$hash, type.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('mandatory', mandatory)
          ..add('type', type))
        .toString();
  }
}

class V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder
    implements
        Builder<
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner,
            V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder> {
  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner?
      _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  bool? _mandatory;
  bool? get mandatory => _$this._mandatory;
  set mandatory(bool? mandatory) => _$this._mandatory = mandatory;

  String? _type;
  String? get type => _$this._type;
  set type(String? type) => _$this._type = type;

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder() {
    V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
        ._defaults(this);
  }

  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder
      get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _mandatory = $v.mandatory;
      _type = $v.type;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(
      V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
          other) {
    ArgumentError.checkNotNull(other, 'other');
    _$v = other
        as _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner;
  }

  @override
  void update(
      void Function(
              V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
      build() => _build();

  _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
      _build() {
    final _$result = _$v ??
        new _$V1BffWebOrganizationsOrganizationIdProjectsProjectIdFormsFormIdGet200ResponseFieldsInner
            ._(
          id: id,
          name: name,
          mandatory: mandatory,
          type: type,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
