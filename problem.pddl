(define (problem logistics-delivery-routing-1)
    (:domain logistics-delivery-routing)

    (:objects
        depot-a hub-a depot-b airport-a airport-b - location
        truck-1 truck-2 plane-1 - vehicle
        pkg-1 pkg-2 - package
    )

    (:init
        ;; Type predicates
        (is-truck truck-1)
        (is-truck truck-2)
        (is-aeroplane plane-1)
        (is-airport airport-a)
        (is-airport airport-b)

        ;; Network topology
        (road-connected depot-a hub-a)
        (road-connected hub-a depot-a)
        (road-connected hub-a airport-a)
        (road-connected airport-a hub-a)
        (road-connected depot-b airport-b)
        (road-connected airport-b depot-b)

        ;; Fuel costs & travel durations
        (= (fuel-cost truck-1 depot-a hub-a) 20)
        (= (fuel-cost truck-1 hub-a depot-a) 20)
        (= (fuel-cost truck-1 hub-a airport-a) 30)
        (= (fuel-cost truck-1 airport-a hub-a) 30)

        (= (travel-time truck-1 depot-a hub-a) 2)
        (= (travel-time truck-1 hub-a depot-a) 2)
        (= (travel-time truck-1 hub-a airport-a) 3)
        (= (travel-time truck-1 airport-a hub-a) 3)

        (= (fuel-cost truck-2 airport-b depot-b) 25)
        (= (fuel-cost truck-2 depot-b airport-b) 25)
        (= (travel-time truck-2 airport-b depot-b) 3)
        (= (travel-time truck-2 depot-b airport-b) 3)

        (= (fuel-cost plane-1 airport-a airport-b) 1000)
        (= (fuel-cost plane-1 airport-b airport-a) 1000)
        (= (travel-time plane-1 airport-a airport-b) 5)
        (= (travel-time plane-1 airport-b airport-a) 5)

        ;; Refueling stations
        (has-fuel-station hub-a)
        (has-fuel-station airport-a)
        (has-fuel-station airport-b)

        ;; Vehicle states & limits
        (at-veh truck-1 depot-a)
        (= (fuel truck-1) 40)
        (= (max-fuel truck-1) 60)
        (= (current-load truck-1) 0)
        (= (max-capacity truck-1) 15)

        (at-veh truck-2 airport-b)
        (= (fuel truck-2) 60)
        (= (max-fuel truck-2) 60)
        (= (current-load truck-2) 0)
        (= (max-capacity truck-2) 20)

        (at-veh plane-1 airport-a)
        (= (fuel plane-1) 1200)
        (= (max-fuel plane-1) 1500)
        (= (current-load plane-1) 0)
        (= (max-capacity plane-1) 100)

        ;; Packages
        (at-pkg pkg-1 depot-a)
        (= (weight pkg-1) 10)
        (at-pkg pkg-2 depot-a)
        (= (weight pkg-2) 8)

        ;; Global metric tracker
        (= (total-fuel-used) 0)
    )

    (:goal
        (and
            (at-pkg pkg-1 depot-b)
            (at-pkg pkg-2 depot-b)
        )
    )

    (:metric minimize
        (total-fuel-used)
    )
)