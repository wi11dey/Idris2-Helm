{{- define "{__mainExpression:0}" -}}
  {{- $args := (get . "args") -}}
  {{- /* (Interactive):1:1--1:1 */  -}}
  {{- $x0 := (dict "template" "{{__mainExpression:0}:0}" "nargs" 1 "args" (list)) -}}
  {{- toYaml /* (Interactive):1:1--1:1 */ (fromYaml (include "PrimIO.unsafePerformIO" (dict "args" (list $x0) "root" (get . "root")))) -}}
{{- end -}}

{{- define "{{__mainExpression:0}:0}" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- toYaml (fromYaml (include "Main.main" (dict "args" (list $x0) "root" (get . "root")))) -}}
{{- end -}}

{{- define "prim__sub_Integer" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- toYaml (sub $x0 $x1) -}}
{{- end -}}

{{- define "Main.test" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- $x2 := (add $x0 $x1) -}}
  {{- $x3 := /* Test:2:20--2:21 */ 5 -}}
  {{- toYaml (add $x2 $x3) -}}
{{- end -}}

{{- define "Main.main" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- /* Prelude.IO:98:22--98:34 */  -}}
  {{- /* Test:5:26--5:30 */  -}}
  {{- $x1 := /* Test:5:31--5:32 */ 1 -}}
  {{- /* Test:5:26--5:30 */  -}}
  {{- $x2 := /* Test:5:33--5:34 */ 2 -}}
  {{- $x3 := /* Test:5:26--5:30 */ (fromYaml (include "Main.test" (dict "args" (list $x1 $x2) "root" (get . "root")))) -}}
  {{- $x4 := (fromYaml (include "Prelude.Show.show" (dict "args" (list $x3) "root" (get . "root")))) -}}
  {{- $x5 := /* Prelude.IO:103:45--103:47 */ "\n" -}}
  {{- $x6 := (append $x4 $x5) -}}
  {{- toYaml /* Prelude.IO:98:22--98:34 */ (fromYaml (include "Prelude.IO.prim__putStr" (dict "args" (list $x6 $x0) "root" (get . "root")))) -}}
{{- end -}}

{{- define "Prelude.Types.prim__integerToNat" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $x1 := /* Prelude.Types:29:37--29:38 */ 0 -}}
  {{- $x2 := (le $x1 $x0) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $result := false -}}
  {{- if (eq $x2 0) -}}
    {{- $result = /* Prelude.Types:31:12--31:13 */ 0 -}}
  {{- else -}}
    {{- $result = /* Prelude.Types:27:1--27:36 */ $x0 -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.EqOrd.compare" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.EqOrd:121:21--121:25 */  -}}
  {{- $x3 := /* Prelude.EqOrd:174:1--179:47 */ (fromYaml (include "Prelude.EqOrd.<" (dict "args" (list $x0 $x1) "root" (get . "root")))) -}}
  {{- /* Prelude.EqOrd:121:21--121:25 */  -}}
  {{- $result := false -}}
  {{- if (eq $x3 1) -}}
    {{- $result = /* Prelude.EqOrd:174:1--179:47 */ 0 -}}
  {{- else if (eq $x3 0) -}}
    {{- /* Prelude.EqOrd:18:22--18:26 */  -}}
    {{- $x2 := /* Prelude.EqOrd:43:1--45:44 */ (fromYaml (include "Prelude.EqOrd.==" (dict "args" (list $x0 $x1) "root" (get . "root")))) -}}
    {{- /* Prelude.EqOrd:18:22--18:26 */  -}}
    {{- $result := false -}}
    {{- if (eq $x2 1) -}}
      {{- $result = /* Prelude.EqOrd:174:1--179:47 */ 1 -}}
    {{- else if (eq $x2 0) -}}
      {{- $result = /* Prelude.EqOrd:174:1--179:47 */ 2 -}}
    {{- end -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.EqOrd.==" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.EqOrd:105:4--105:12 */  -}}
  {{- $result := false -}}
  {{- if (eq $x0 0) -}}
    {{- /* Prelude.EqOrd:105:4--105:12 */  -}}
    {{- $result := false -}}
    {{- if (eq $x1 0) -}}
      {{- $result = /* Prelude.EqOrd:106:14--106:18 */ 1 -}}
    {{- else -}}
      {{- $result = /* Prelude.EqOrd:109:14--109:19 */ 0 -}}
    {{- end -}}
  {{- else if (eq $x0 1) -}}
    {{- /* Prelude.EqOrd:105:4--105:12 */  -}}
    {{- $result := false -}}
    {{- if (eq $x1 1) -}}
      {{- $result = /* Prelude.EqOrd:107:14--107:18 */ 1 -}}
    {{- else -}}
      {{- $result = /* Prelude.EqOrd:109:14--109:19 */ 0 -}}
    {{- end -}}
  {{- else if (eq $x0 2) -}}
    {{- /* Prelude.EqOrd:105:4--105:12 */  -}}
    {{- $result := false -}}
    {{- if (eq $x1 2) -}}
      {{- $result = /* Prelude.EqOrd:108:14--108:18 */ 1 -}}
    {{- else -}}
      {{- $result = /* Prelude.EqOrd:109:14--109:19 */ 0 -}}
    {{- end -}}
  {{- else -}}
    {{- $result = /* Prelude.EqOrd:109:14--109:19 */ 0 -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.EqOrd.==" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $x2 := (eq $x0 $x1) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $result := false -}}
  {{- if (eq $x2 0) -}}
    {{- $result = /* Prelude.Basics:178:15--178:20 */ 0 -}}
  {{- else -}}
    {{- $result = /* Prelude.Basics:179:15--179:19 */ 1 -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.EqOrd.==" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $x2 := (eq $x0 $x1) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $result := false -}}
  {{- if (eq $x2 0) -}}
    {{- $result = /* Prelude.Basics:178:15--178:20 */ 0 -}}
  {{- else -}}
    {{- $result = /* Prelude.Basics:179:15--179:19 */ 1 -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.EqOrd.<" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $x2 := (lt $x0 $x1) -}}
  {{- /* Prelude.Basics:177:13--177:16 */  -}}
  {{- $result := false -}}
  {{- if (eq $x2 0) -}}
    {{- $result = /* Prelude.Basics:178:15--178:20 */ 0 -}}
  {{- else -}}
    {{- $result = /* Prelude.Basics:179:15--179:19 */ 1 -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.EqOrd./=" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Basics:150:12--150:16 */  -}}
  {{- $x2 := /* Prelude.EqOrd:104:1--109:19 */ (fromYaml (include "Prelude.EqOrd.==" (dict "args" (list $x0 $x1) "root" (get . "root")))) -}}
  {{- /* Prelude.Basics:150:12--150:16 */  -}}
  {{- $result := false -}}
  {{- if (eq $x2 1) -}}
    {{- $result = /* Prelude.Basics:151:12--151:17 */ 0 -}}
  {{- else if (eq $x2 0) -}}
    {{- $result = /* Prelude.Basics:152:13--152:17 */ 1 -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.EqOrd.compareInteger" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- toYaml /* Prelude.EqOrd:174:1--179:47 */ (fromYaml (include "Prelude.EqOrd.compare" (dict "args" (list $x0 $x1) "root" (get . "root")))) -}}
{{- end -}}

{{- define "Prelude.Show.show" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- /* Prelude.Show:106:1--108:46 */  -}}
  {{- $x1 := /* Prelude.Show:106:1--108:46 */ /* Prelude.Show.Open */ (dict "tag" 0 "args" (list)) -}}
  {{- toYaml /* Prelude.Show:106:1--108:46 */ (fromYaml (include "Prelude.Show.showPrec" (dict "args" (list $x1 $x0) "root" (get . "root")))) -}}
{{- end -}}

{{- define "Prelude.Show.showPrec" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Show:108:14--108:25 */  -}}
  {{- $x2 := /* Prelude.Show:108:26--108:46 */ (dict "template" "Prelude.Show.{showPrec_Show_Int:0}" "nargs" 1 "args" (list)) -}}
  {{- toYaml /* Prelude.Show:108:14--108:25 */ (fromYaml (include "Prelude.Show.primNumShow" (dict "args" (list $x2 $x0 $x1) "root" (get . "root")))) -}}
{{- end -}}

{{- define "Prelude.Show.{showPrec_Show_Int:0}" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- toYaml (printf "%d" $x0) -}}
{{- end -}}

{{- define "Prelude.Show.compare" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Show:37:5--37:9 */  -}}
  {{- $result := false -}}
  {{- if (eq (get $x0 "tag") 4) -}}
    {{- $x2 := (index (get $x0 "args") 2) -}}
    {{- /* Prelude.Show:37:5--37:9 */  -}}
    {{- $result := false -}}
    {{- if (eq (get $x1 "tag") 4) -}}
      {{- $x3 := (index (get $x1 "args") 3) -}}
      {{- $result = /* Prelude.EqOrd:174:1--179:47 */ (fromYaml (include "Prelude.EqOrd.compare" (dict "args" (list $x2 $x3) "root" (get . "root")))) -}}
    {{- else -}}
      {{- $x4 := /* Prelude.Show:39:40--39:47 */ (fromYaml (include "Prelude.Show.precCon" (dict "args" (list $x0) "root" (get . "root")))) -}}
      {{- $x5 := /* Prelude.Show:39:52--39:59 */ (fromYaml (include "Prelude.Show.precCon" (dict "args" (list $x1) "root" (get . "root")))) -}}
      {{- $result = (fromYaml (include "Prelude.EqOrd.compare" (dict "args" (list $x4 $x5) "root" (get . "root")))) -}}
    {{- end -}}
  {{- else -}}
    {{- $x6 := /* Prelude.Show:39:40--39:47 */ (fromYaml (include "Prelude.Show.precCon" (dict "args" (list $x0) "root" (get . "root")))) -}}
    {{- $x7 := /* Prelude.Show:39:52--39:59 */ (fromYaml (include "Prelude.Show.precCon" (dict "args" (list $x1) "root" (get . "root")))) -}}
    {{- $result = (fromYaml (include "Prelude.EqOrd.compare" (dict "args" (list $x6 $x7) "root" (get . "root")))) -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.Show.>=" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- $x2 := /* Prelude.Show:36:1--39:62 */ (fromYaml (include "Prelude.Show.compare" (dict "args" (list $x0 $x1) "root" (get . "root")))) -}}
  {{- $x3 := /* Prelude.Show:36:1--39:62 */ 0 -}}
  {{- toYaml (fromYaml (include "Prelude.EqOrd./=" (dict "args" (list $x2 $x3) "root" (get . "root")))) -}}
{{- end -}}

{{- define "Prelude.Show.showParens" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Show:71:19--71:23 */  -}}
  {{- $result := false -}}
  {{- if (eq $x0 0) -}}
    {{- $result = /* Prelude.Show:68:1--71:44 */ $x1 -}}
  {{- else if (eq $x0 1) -}}
    {{- $x3 := /* Prelude.Show:73:23--73:24 */ "(" -}}
    {{- $x2 := /* Prelude.Show:73:35--73:36 */ ")" -}}
    {{- $x4 := (append $x1 $x2) -}}
    {{- $result = (append $x3 $x4) -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.Show.primNumShow" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- $x2 := (index $args 2) -}}
  {{- /* Prelude.Show:104:25--104:34 */  -}}
  {{- /* Prelude.Show:103:1--103:51 */  -}}
  {{- $newArgs := (append (get $x0 "args") $x2) -}}
  {{- $result := false -}}
  {{- if (eq (len $newArgs) (get $x0 "nargs")) -}}
    {{- $result = (fromYaml (include (get $x0 "template") (dict "args" $newArgs "root" (get . "root")))) -}}
  {{- else -}}
    {{- $result = (set (mustDeepCopy $x0) "args" $newArgs) -}}
  {{- end -}}
  {{- $x3 := $result -}}
  {{- /* Prelude.Show:104:38--104:48 */  -}}
  {{- /* Prelude.Basics:157:13--157:17 */  -}}
  {{- /* Prelude.Show:36:1--39:62 */  -}}
  {{- $x4 := /* Prelude.Show:104:55--104:66 */ /* Prelude.Show.PrefixMinus */ (dict "tag" 5 "args" (list)) -}}
  {{- $x6 := /* Prelude.Show:36:1--39:62 */ (fromYaml (include "Prelude.Show.>=" (dict "args" (list $x1 $x4) "root" (get . "root")))) -}}
  {{- /* Prelude.Basics:157:13--157:17 */  -}}
  {{- $result := false -}}
  {{- if (eq $x6 1) -}}
    {{- /* Prelude.Show:104:70--104:81 */  -}}
    {{- $x5 := /* Prelude.Show:104:82--104:90 */ (dict "template" "Prelude.Show.{primNumShow:0}" "nargs" 1 "args" (list)) -}}
    {{- $result = /* Prelude.Show:104:70--104:81 */ (fromYaml (include "Prelude.Show.firstCharIs" (dict "args" (list $x5 $x3) "root" (get . "root")))) -}}
  {{- else if (eq $x6 0) -}}
    {{- $result = /* Prelude.Basics:159:16--159:21 */ 0 -}}
  {{- end -}}
  {{- $x7 := $result -}}
  {{- toYaml /* Prelude.Show:104:38--104:48 */ (fromYaml (include "Prelude.Show.showParens" (dict "args" (list $x7 $x3) "root" (get . "root")))) -}}
{{- end -}}

{{- define "Prelude.Show.{primNumShow:0}" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := /* Prelude.Show:104:86--104:89 */ '-' -}}
  {{- toYaml (fromYaml (include "Prelude.EqOrd.==" (dict "args" (list $x0 $x1) "root" (get . "root")))) -}}
{{- end -}}

{{- define "Prelude.Show.precCon" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- /* Prelude.Show:22:11--22:15 */  -}}
  {{- $result := false -}}
  {{- if (eq (get $x0 "tag") 0) -}}
    {{- $result = /* Prelude.Show:23:23--23:24 */ 0 -}}
  {{- else if (eq (get $x0 "tag") 1) -}}
    {{- $result = /* Prelude.Show:24:23--24:24 */ 1 -}}
  {{- else if (eq (get $x0 "tag") 2) -}}
    {{- $result = /* Prelude.Show:25:23--25:24 */ 2 -}}
  {{- else if (eq (get $x0 "tag") 3) -}}
    {{- $result = /* Prelude.Show:26:23--26:24 */ 3 -}}
  {{- else if (eq (get $x0 "tag") 4) -}}
    {{- $x1 := (index (get $x0 "args") 1) -}}
    {{- $result = /* Prelude.Show:27:23--27:24 */ 4 -}}
  {{- else if (eq (get $x0 "tag") 5) -}}
    {{- $result = /* Prelude.Show:28:23--28:24 */ 5 -}}
  {{- else if (eq (get $x0 "tag") 6) -}}
    {{- $result = /* Prelude.Show:29:23--29:24 */ 6 -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "Prelude.Show.firstCharIs" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* Prelude.Show:99:33--99:39 */  -}}
  {{- $result := false -}}
  {{- if (eq $x1 "") -}}
    {{- $result = /* Prelude.Show:100:20--100:25 */ 0 -}}
  {{- else -}}
    {{- /* Prelude.Show:99:1--99:47 */  -}}
    {{- $x2 := (substr 0 1 $x1) -}}
    {{- /* Prelude.Show:99:1--99:47 */  -}}
    {{- $newArgs := (append (get $x0 "args") $x2) -}}
    {{- $result := false -}}
    {{- if (eq (len $newArgs) (get $x0 "nargs")) -}}
      {{- $result = (fromYaml (include (get $x0 "template") (dict "args" $newArgs "root" (get . "root")))) -}}
    {{- else -}}
      {{- $result = (set (mustDeepCopy $x0) "args" $newArgs) -}}
    {{- end -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

{{- define "PrimIO.unsafePerformIO" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- /* PrimIO:106:7--106:24 */  -}}
  {{- $x1 := /* PrimIO:106:27--106:28 */ (dict "template" "PrimIO.{unsafePerformIO:0}" "nargs" 2 "args" (list $x0)) -}}
  {{- toYaml /* PrimIO:106:7--106:24 */ (fromYaml (include "PrimIO.unsafeCreateWorld" (dict "args" (list $x1) "root" (get . "root")))) -}}
{{- end -}}

{{- define "PrimIO.{unsafePerformIO:0}" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- $x1 := (index $args 1) -}}
  {{- /* PrimIO:14:30--14:37 */  -}}
  {{- /* PrimIO:104:19--104:23 */  -}}
  {{- $newArgs := (append (get $x0 "args") $x1) -}}
  {{- $result := false -}}
  {{- if (eq (len $newArgs) (get $x0 "nargs")) -}}
    {{- $result = (fromYaml (include (get $x0 "template") (dict "args" $newArgs "root" (get . "root")))) -}}
  {{- else -}}
    {{- $result = (set (mustDeepCopy $x0) "args" $newArgs) -}}
  {{- end -}}
  {{- $x2 := $result -}}
  {{- toYaml /* PrimIO:14:30--14:37 */ $x2 -}}
{{- end -}}

{{- define "PrimIO.unsafeCreateWorld" -}}
  {{- $args := (get . "args") -}}
  {{- $x0 := (index $args 0) -}}
  {{- /* PrimIO:97:1--97:53 */  -}}
  {{- $x1 := /* PrimIO:98:25--98:33 */ 0 -}}
  {{- /* PrimIO:97:1--97:53 */  -}}
  {{- $newArgs := (append (get $x0 "args") $x1) -}}
  {{- $result := false -}}
  {{- if (eq (len $newArgs) (get $x0 "nargs")) -}}
    {{- $result = (fromYaml (include (get $x0 "template") (dict "args" $newArgs "root" (get . "root")))) -}}
  {{- else -}}
    {{- $result = (set (mustDeepCopy $x0) "args" $newArgs) -}}
  {{- end -}}
  {{- toYaml $result -}}
{{- end -}}

