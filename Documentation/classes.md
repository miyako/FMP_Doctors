# クラス一覧

`Project/Sources/Classes/` の ORDA エンティティクラスです。FileMaker の計算フィールドやポータル参照は、ここで定義した計算属性に置き換えています。

### `DoctorDepartmentsEntity`

- パス: `Project/Sources/Classes/DoctorDepartmentsEntity.4dm`
- 概要: DoctorDepartmentsEntity — one 診療科 row of a doctor (FileMaker 会員診療科). The FileMaker layout showed the joined 診療科名 through a calculation field; here the relation is traversed on demand.
- 継承: `Entity`（ORDA データクラス）
- 計算属性:
  | 属性 | 型 |
  | --- | --- |
  | `departmentLabel` | Text |

### `DoctorSocietiesEntity`

- パス: `Project/Sources/Classes/DoctorSocietiesEntity.4dm`
- 概要: DoctorSocietiesEntity — one 学会 row of a doctor (FileMaker 会員学会).
- 継承: `Entity`（ORDA データクラス）
- 計算属性:
  | 属性 | 型 |
  | --- | --- |
  | `societyLabel` | Text |

### `DoctorSpecialtiesEntity`

- パス: `Project/Sources/Classes/DoctorSpecialtiesEntity.4dm`
- 概要: DoctorSpecialtiesEntity — one 専門医 row of a doctor (FileMaker 会員専門医).
- 継承: `Entity`（ORDA データクラス）
- 計算属性:
  | 属性 | 型 |
  | --- | --- |
  | `specialtyLabel` | Text |
  | `acquiredLabel` | Text |

### `DoctorsEntity`

- パス: `Project/Sources/Classes/DoctorsEntity.4dm`
- 概要: DoctorsEntity — a doctor (FileMaker `会員` record).  FileMaker kept 年齢 as a stored text field and the representative 診療科 as a pointer to one 会員診療科 join row; the port computes age from 生年月日
- 継承: `Entity`（ORDA データクラス）
- 計算属性:
  | 属性 | 型 |
  | --- | --- |
  | `ageText` | Text |
  | `primaryDepartmentName` | Text |
  | `displayName` | Text |
