import GlenMirrorKit_Firefox_Common
import GlenMirrorKit_Firefox_Redux

public enum Firefox {
    public enum Redux {}
}

public extension Firefox.Redux {
    typealias Action = GlenMirrorKit_Firefox_Redux.Action
    typealias ActionType = GlenMirrorKit_Firefox_Redux.ActionType
    typealias ModernAction = GlenMirrorKit_Firefox_Redux.ModernAction
    typealias DispatchStore = GlenMirrorKit_Firefox_Redux.DispatchStore
    typealias DefaultDispatchStore = GlenMirrorKit_Firefox_Redux.DefaultDispatchStore
    typealias Middleware<State> = GlenMirrorKit_Firefox_Redux.Middleware<State>
    typealias MiddlewareClosure<State> = GlenMirrorKit_Firefox_Redux.MiddlewareClosure<State>
    typealias LegacyMiddlewareClosure<State> = GlenMirrorKit_Firefox_Redux.LegacyMiddlewareClosure<State>
    typealias Reducer<State> = GlenMirrorKit_Firefox_Redux.Reducer<State>
    typealias ReducerMethod<State> = GlenMirrorKit_Firefox_Redux.ReducerMethod<State>
    typealias LegacyReducerMethod<State> = GlenMirrorKit_Firefox_Redux.LegacyReducerMethod<State>
    typealias StateType = GlenMirrorKit_Firefox_Redux.StateType
    typealias Store<State: StateType & Sendable> = GlenMirrorKit_Firefox_Redux.Store<State>
    typealias AnyStoreSubscriber = GlenMirrorKit_Firefox_Redux.AnyStoreSubscriber
    typealias StoreSubscriber = GlenMirrorKit_Firefox_Redux.StoreSubscriber
    typealias Subscription<State: Equatable> = GlenMirrorKit_Firefox_Redux.Subscription<State>
    typealias WindowUUID = GlenMirrorKit_Firefox_Common.WindowUUID
    typealias Logger = GlenMirrorKit_Firefox_Common.Logger
    typealias DefaultLogger = GlenMirrorKit_Firefox_Common.DefaultLogger
}
