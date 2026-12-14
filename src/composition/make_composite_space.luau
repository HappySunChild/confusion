--!strict
--!native
--!optimize 2

const composition = require("./types")

const function make_composite_space(...: composition.CompositeRange): composition.Space
	const ranges = { ... }

	return {
		to_displacement = function(position: { number }, relative_to: { number }): { number }
			const final_displacement = {}

			for _, range in ranges do
				table.move(
					range.space.to_displacement(
						table.move(position, range.from, range.to, 1, {}),
						table.move(relative_to, range.from, range.to, 1, {})
					),
					1,
					range.from - range.to + 1,
					range.from,
					final_displacement
				)
			end

			return final_displacement
		end,
		to_position = function(position: { number }, relative_to: { number }): { number }
			const final_position = {}

			for _, range in ranges do
				table.move(
					range.space.to_position(
						table.move(position, range.from, range.to, 1, {}),
						table.move(relative_to, range.from, range.to, 1, {})
					),
					1,
					range.from - range.to + 1,
					range.from,
					final_position
				)
			end

			return final_position
		end,
	}
end

return make_composite_space
