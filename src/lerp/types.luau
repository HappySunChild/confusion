--!strict

export type Lerper<T> = (alpha: number) -> T
export type LerperProducer = <T>(x: T, y: T) -> Lerper<T>

return nil
