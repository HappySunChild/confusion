--!strict

const core = require("@core/types")

export type StyleSheetProperties = {
	derives: { StyleSheet }?,
	rules: { [number]: StyleRule }?,
	tokens: { [string]: core.UsedAs<any> }?,

	parent: core.UsedAs<Instance>?,
	name: core.UsedAs<string>?,
}

export type StyleRuleProperties = {
	transitions: { [string]: TweenInfo | string }?,

	[string]: any,
}

export type StyleSheetConstructor = (scope: core.Scope, properties: StyleSheetProperties) -> StyleSheet
export type StyleRuleConstructor = (scope: core.Scope, selector: string, properties: StyleRuleProperties) -> StyleRule

return nil
