--!strict

export type Lerper<T> = (alpha: number) -> T
export type Producer<T> = (x: T, y: T) -> Lerper<T>

return nil
