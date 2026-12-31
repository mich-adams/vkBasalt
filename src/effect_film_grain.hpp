#ifndef EFFECT_FILM_GRAIN_HPP_INCLUDED
#define EFFECT_FILM_GRAIN_HPP_INCLUDED
#include <vector>
#include <fstream>
#include <string>
#include <iostream>
#include <vector>
#include <unordered_map>
#include <memory>

#include "vulkan_include.hpp"

#include "effect_simple.hpp"
#include "config.hpp"

namespace vkBasalt
{
    class FilmGrainEffect : public SimpleEffect
    {
    public:
        FilmGrainEffect(LogicalDevice*       pLogicalDevice,
                        VkFormat             format,
                        VkExtent2D           imageExtent,
                        std::vector<VkImage> inputImages,
                        std::vector<VkImage> outputImages,
                        Config*              pConfig);
        ~FilmGrainEffect();
    };

} // namespace vkBasalt

#endif // EFFECT_FILM_GRAIN_HPP_INCLUDED
