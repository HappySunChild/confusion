--!strict

const composition = require("@composition/types")

type Compositor<T> = composition.Compositor<T>

export type Compositors = {
	number: {
		linear: Compositor<number>,
	},
	vector: {
		linear: Compositor<vector>,
		colour_oklab: Compositor<vector>,
		colour_linear: Compositor<vector>,
	},

	CFrame: {
		quaternion: Compositor<CFrame>,
	},
	Color3: {
		gamma: Compositor<Color3>,
		linear: Compositor<Color3>,
		oklab: Compositor<Color3>,
	},
	Vector2: {
		linear: Compositor<Vector2>,
	},
	Vector3: {
		linear: Compositor<Vector3>,
	},
}

return nil
