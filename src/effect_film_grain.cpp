#include "effect_film_grain.hpp"

#include <cstring>

#include "image_view.hpp"
#include "descriptor_set.hpp"
#include "buffer.hpp"
#include "renderpass.hpp"
#include "graphics_pipeline.hpp"
#include "framebuffer.hpp"
#include "shader.hpp"
#include "sampler.hpp"

#include "shader_sources.hpp"

namespace vkBasalt
{
    FilmGrainEffect::FilmGrainEffect(LogicalDevice*       pLogicalDevice,
                                     VkFormat             format,
                                     VkExtent2D           imageExtent,
                                     std::vector<VkImage> inputImages,
                                     std::vector<VkImage> outputImages,
                                     Config*              pConfig)
    {

        vertexCode   = full_screen_triangle_vert;
        fragmentCode = film_grain_frag;

        struct
        {
            float amount;
            float size;
        } grainOptions{};

        grainOptions.amount = pConfig->getOption<float>("filmGrainAmount", 0.05);
        grainOptions.size   = pConfig->getOption<float>("filmGrainSize", 1.0);

        std::vector<VkSpecializationMapEntry> specMapEntrys(2);

        for (uint32_t i = 0; i < specMapEntrys.size(); i++)
        {
            specMapEntrys[i].constantID = i;
            specMapEntrys[i].offset     = sizeof(float) * i;
            specMapEntrys[i].size       = sizeof(float);
        }

        VkSpecializationInfo specializationInfo;
        specializationInfo.mapEntryCount = specMapEntrys.size();
        specializationInfo.pMapEntries   = specMapEntrys.data();
        specializationInfo.dataSize      = sizeof(grainOptions);
        specializationInfo.pData         = &grainOptions;

        pVertexSpecInfo   = nullptr;
        pFragmentSpecInfo = &specializationInfo;

        init(pLogicalDevice, format, imageExtent, inputImages, outputImages, pConfig);
    }
    FilmGrainEffect::~FilmGrainEffect()
    {
    }

} // namespace vkBasalt
