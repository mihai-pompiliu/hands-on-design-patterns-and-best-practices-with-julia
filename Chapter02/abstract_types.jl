# Abstract type hierarchy
abstract type Asset end

abstract type Property <: Asset end
abstract type Investment <: Asset end
abstract type Cash <: Asset end

abstract type House <: Property end
abstract type Apartment <: Property end

abstract type FixedIncome <: Investment end
abstract type Equity <: Investment end

# simple functions on abstract types
describe(a::Asset) = "Something valuable"
describe(e::Investment) = "Financial investment"
describe(e::Property) = "Physical property"

# function that just raise an error
"""
    location(p::Property) 

Returns the location of the property as a tuple of (latitude, longitude).
"""
location(p::Property) = error("Location is not defined in the concrete type")

# interaction function that works at the abstract type level
function walking_distance(p1::Property, p2::Property)
    loc1 = location(p1)
    loc2 = location(p2)
    return abs(loc1.x - loc2.x) + abs(loc1.y - loc2.y)
end


# --- Demo / concrete types and simple ASCII visualization ---
# concrete implementations for the abstract property types
struct HouseImpl <: House
    x::Float64
    y::Float64
    name::String
end

struct ApartmentImpl <: Apartment
    x::Float64
    y::Float64
    name::String
end

# implement location for the concrete types
location(h::HouseImpl) = (x = h.x, y = h.y)
location(a::ApartmentImpl) = (x = a.x, y = a.y)

# pretty-print demo that shows describe, locations and walking distance
function _demo()
    h = HouseImpl(2.0, 3.0, "Casa Roja")
    a = ApartmentImpl(7.0, 6.0, "Apto Azul")

    println("describe(h): ", describe(h))
    println("describe(a): ", describe(a))
    println("location(h): ", location(h))
    println("location(a): ", location(a))
    println("walking_distance(h, a): ", walking_distance(h, a))

    # simple ASCII scatter plot
    pts = [(h.x, h.y, 'H'), (a.x, a.y, 'A')]
    xs = [p[1] for p in pts]
    ys = [p[2] for p in pts]

    xmin, xmax = minimum(xs), maximum(xs)
    ymin, ymax = minimum(ys), maximum(ys)

    # grid size
    W = 40
    Ht = 10

    # use '.' for empty cells so the grid is visible in consoles that collapse spaces
    grid = ["." for i in 1:Ht, j in 1:W]

    for (x,y,ch) in pts
        # normalize to grid indices
        j = Int( clamp( round((x - xmin) / (xmax - xmin + 1e-9) * (W-1)) + 1, 1, W ) )
        i = Int( clamp( round((y - ymin) / (ymax - ymin + 1e-9) * (Ht-1)) + 1, 1, Ht ) )
        # invert row for display (y grows upwards)
        grid[Ht - i + 1, j] = string(ch)
    end

    println("\nASCII visualization (H=House, A=Apartment):")
    for r in 1:Ht
        println(join(grid[r, :]))
    end
end

# run demo when file is executed
if abspath(PROGRAM_FILE) == @__FILE__
    _demo()
end

