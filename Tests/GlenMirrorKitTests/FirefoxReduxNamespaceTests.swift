import Foundation
import GlenMirrorKit
import GlenMirrorKit_Firefox_Redux
import XCTest

private struct CounterState: Firefox.Redux.StateType {
    var count: Int

    static func defaultState(from state: CounterState) -> CounterState {
        state
    }
}

private enum CounterAction: Firefox.Redux.ModernAction {
    case increment
}

@MainActor
private final class CounterSubscriber: Firefox.Redux.StoreSubscriber {
    var observedCounts: [Int] = []

    func subscribeToRedux() {}

    func newState(state: CounterState) {
        observedCounts.append(state.count)
    }
}

@MainActor
final class FirefoxReduxNamespaceTests: XCTestCase {
    func testUmbrellaNamespaceAndDirectModuleShareSameTypes() {
        let reducer: Firefox.Redux.Reducer<CounterState> = (
            legacyReducer: { state, _ in state },
            modernReducer: { state, action, _ in
                guard let action = action as? CounterAction else { return state }
                switch action {
                case .increment:
                    return CounterState(count: state.count + 1)
                }
            }
        )

        let store = Firefox.Redux.Store(state: CounterState(count: 0), reducer: reducer)
        let directStore: GlenMirrorKit_Firefox_Redux.Store<CounterState> = store
        let subscriber = CounterSubscriber()
        directStore.subscribe(subscriber)

        directStore.dispatch(CounterAction.increment, forWindowUUID: Firefox.Redux.WindowUUID())

        XCTAssertEqual(store.state.count, 1)
        XCTAssertEqual(subscriber.observedCounts, [0, 1])
    }
}
