(define (domain logistics-delivery-routing)
    (:requirements :strips :typing :fluents :durative-actions)

    (:types
        location vehicle package - object
    )

    (:predicates
        (is-truck ?v - vehicle)
        (is-aeroplane ?v - vehicle)
        (is-airport ?l - location)
        (at-veh ?veh - vehicle ?loc - location)
        (at-pkg ?pkg - package ?loc - location)
        (in ?pkg - package ?veh - vehicle)
        (road-connected ?from ?to - location)
        (has-fuel-station ?loc - location)
    )

    (:functions
        (fuel ?v - vehicle)
        (max-fuel ?v - vehicle)
        (fuel-cost ?v - vehicle ?from ?to - location)
        (travel-time ?v - vehicle ?from ?to - location)
        (total-fuel-used)
        (current-load ?v - vehicle)
        (max-capacity ?v - vehicle)
        (weight ?p - package)
    )

    (:durative-action load
        :parameters (?pkg - package ?veh - vehicle ?loc - location)
        :duration (= ?duration 1)
        :condition (and
            (at start (at-pkg ?pkg ?loc))
            (over all (at-veh ?veh ?loc))
            (at start (<= (+ (current-load ?veh) (weight ?pkg)) (max-capacity ?veh)))
        )
        :effect (and
            (at start (not (at-pkg ?pkg ?loc)))
            (at end (in ?pkg ?veh))
            (at end (increase (current-load ?veh) (weight ?pkg)))
        )
    )

    (:durative-action unload
        :parameters (?pkg - package ?veh - vehicle ?loc - location)
        :duration (= ?duration 1)
        :condition (and
            (at start (in ?pkg ?veh))
            (over all (at-veh ?veh ?loc))
        )
        :effect (and
            (at start (not (in ?pkg ?veh)))
            (at end (at-pkg ?pkg ?loc))
            (at end (decrease (current-load ?veh) (weight ?pkg)))
        )
    )

    (:durative-action drive-truck
        :parameters (?trk - vehicle ?from ?to - location)
        :duration (= ?duration (travel-time ?trk ?from ?to))
        :condition (and
            (over all (is-truck ?trk))
            (at start (at-veh ?trk ?from))
            (over all (road-connected ?from ?to))
            (at start (>= (fuel ?trk) (fuel-cost ?trk ?from ?to)))
        )
        :effect (and
            (at start (not (at-veh ?trk ?from)))
            (at end (at-veh ?trk ?to))
            (at end (decrease (fuel ?trk) (fuel-cost ?trk ?from ?to)))
            (at end (increase
                    (total-fuel-used)
                    (fuel-cost ?trk ?from ?to)))
        )
    )

    (:durative-action fly-aeroplane
        :parameters (?pln - vehicle ?from ?to - location)
        :duration (= ?duration (travel-time ?pln ?from ?to))
        :condition (and
            (over all (is-aeroplane ?pln))
            (over all (is-airport ?from))
            (over all (is-airport ?to))
            (at start (at-veh ?pln ?from))
            (at start (>= (fuel ?pln) (fuel-cost ?pln ?from ?to)))
        )
        :effect (and
            (at start (not (at-veh ?pln ?from)))
            (at end (at-veh ?pln ?to))
            (at end (decrease (fuel ?pln) (fuel-cost ?pln ?from ?to)))
            (at end (increase
                    (total-fuel-used)
                    (fuel-cost ?pln ?from ?to)))
        )
    )

    (:durative-action refuel
        :parameters (?veh - vehicle ?loc - location)
        :duration (= ?duration 2)
        :condition (and
            (over all (at-veh ?veh ?loc))
            (over all (has-fuel-station ?loc))
            (at start (< (fuel ?veh) (max-fuel ?veh)))
        )
        :effect (and
            (at end (assign (fuel ?veh) (max-fuel ?veh)))
        )
    )
)